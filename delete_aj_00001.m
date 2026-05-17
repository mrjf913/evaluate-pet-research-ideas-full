folderPath = '3D_3'; % 替换为实际路径
fileList = dir(folderPath);

for k = 1:length(fileList)
    if ~fileList(k).isdir
        fileName = fileList(k).name;
        [~, name, ~] = fileparts(fileName); % 获取无扩展名的文件名
        
        % 使用正则表达式匹配以a/b/c/d_00001结尾的文件名
        if ~isempty(regexp(name, '[a-q]_00001$', 'once'))
            fullPath = fullfile(folderPath, fileName);
            delete(fullPath);
            fprintf('已删除文件：%s\n', fileName);
        end
    end
end