
if status is-interactive
# Commands to run in interactive sessions can go here
end

# Greeting when start
#set -g -x fish_greeting 'Hello, '(whoami)'! Nice to meet you!'
function fish_greeting
    cat ~/.config/fish/banner.txt
    echo
end

# fish git prompt
set __fish_git_prompt_showdirtystate 'yes'
set __fish_git_prompt_showstashstate 'yes'
set __fish_git_prompt_showupstream 'yes'
set __fish_git_prompt_color_branch yellow

# Status Chars
set __fish_git_prompt_char_dirtystate '⚡'
set __fish_git_prompt_char_stagedstate '→'
set __fish_git_prompt_char_stashstate '↩'
set __fish_git_prompt_char_upstream_ahead '↑'
set __fish_git_prompt_char_upstream_behind '↓'
set __fish_git_prompt_char_upstream_equal \uE0A0

set fish_color_error c35359

# env gradle
set -x JAVA_HOME (/usr/libexec/java_home)
set -x ANDROID_HOME $HOME/Library/Android/sdk
set -x PATH $PATH $ANDROID_HOME/emulator $ANDROID_HOME/platform-tools

function fish_prompt
   # set_color 18974e
   # printf (date "+$c2%H$c0:$c2%M$c0:$c2%S>")
    set_color f2777a
    printf '%s@%s%s%s%s>' (whoami) (set_color ff8a00) (hostname | cut -d . -f 1) \
        (set_color $fish_color_cwd) ~(prompt_pwd | string split /)[-1]
    set_color $fish_color_error
    printf '%s ' (__fish_git_prompt)
    set_color normal
end

function fish_title
    set -q argv[1]; or set argv fish
    echo (prompt_pwd | string split /)[-1]
end

function fish_right_prompt -d "Write out the right prompt"
    set_color 18974e
    date '+%d/%m/%y %H:%M:%S'
    set_color normal
end

# git
abbr -a gs  git status -sb
abbr -a ga  git add
abbr -a gb  git branch
abbr -a gc  git commit
abbr -a gcm git commit -m
abbr -a gca git commit --amend
abbr -a gcl git clone
abbr -a gco git checkout
abbr -a gpu git push
abbr -a gp  git pull
abbr -a gl  git l
abbr -a gd  git diff
abbr -a gds git diff --staged
abbr -a gr  git rebase -i HEAD~15
abbr -a gf  git fetch
abbr -a gfc git findcommit
abbr -a gfm git findmessage
abbr -a gco git checkout
abbr -a gsfgp "git submodule foreach git pull && git pull"
abbr -a gsfgpu "git submodule foreach git push && git push"
abbr -a cls clear

# yarn v1
abbr -a yo yarn outdated
abbr -a yc yarn clean
abbr -a yi yarn install
abbr -a yif yarn install --frozen-lock
abbr -a ya yarn android
abbr -a yio yarn ios
abbr -a ys yarn start
abbr -a yab yarn aab
abbr -a yap yarn apk
abbr -a yd yarn dev
abbr -a yb yarn build

# yarn >1
abbr -a yii yarn install --immutable
abbr -a yui yarn upgrade-interactive

# misc
alias reload='exec fish'

fnm env --use-on-cd | source

# Hàm cập nhật symlink toàn hệ thống cho node, npm, npx
function update-link-node
    # 1. Kiểm tra và xóa symlink cũ
    for cmd in node npm npx
        if test -L /usr/local/bin/$cmd
            sudo unlink /usr/local/bin/$cmd
            echo "Removed old symlink /usr/local/bin/$cmd"
        else if test -f /usr/local/bin/$cmd
            echo "Warning: /usr/local/bin/$cmd is a real file, not a symlink!"
            echo "Skipping unlink to avoid deleting system file"
            return 1
        else
            echo "/usr/local/bin/$cmd does not exist, creating new symlink..."
        end
    end
    
    # Lấy đường dẫn thực của node
    set node_path (readlink -f (which node))
    if test -z "$node_path"
        echo "Error: Cannot find node path!"
        return 1
    end
    echo "Node path: $node_path"
    
    # Tạo symlink cho node
    sudo ln -sf $node_path /usr/local/bin/node
    echo "✅ Updated global Node.js to: $node_path"
    
     # Tạo symlink cho npm (cùng thư mục với node)
    set npm_dir (dirname $node_path)
    set npm_path $npm_dir/npm
    if test -f $npm_path
        sudo ln -sf $npm_path /usr/local/bin/npm
        echo "✅ Updated global npm to: $npm_path"
    else
        echo "⚠️  npm not found at $npm_path"
    end
    
    # Tạo symlink cho npx (cùng thư mục với node)
    set npx_path $npm_dir/npx
    if test -f $npx_path
        sudo ln -sf $npx_path /usr/local/bin/npx
        echo "✅ Updated global npx to: $npx_path"
    else
        echo "⚠️  npx not found at $npx_path"
    end
    
    # Kiểm tra kết quả
    for cmd in node npm npx
        if test -L /usr/local/bin/$cmd
            echo "✅ Symlink /usr/local/bin/$cmd created successfully!"
            ls -l /usr/local/bin/$cmd
        else if test -f /usr/local/bin/$cmd
            echo "✅ /usr/local/bin/$cmd is a real file"
        else
            echo "❌ Failed to create symlink for $cmd!"
        end
    end
    #sudo ln -sf (string replace node npm $node_path) /usr/local/bin/npm
    #sudo ln -sf (string replace node npx $node_path) /usr/local/bin/npx
end

#function nvm
#    bash -c "source ~/.nvm/nvm.sh; nvm $argv"
#end

# ENV

rbenv init - fish | source

#starship init fish | source
