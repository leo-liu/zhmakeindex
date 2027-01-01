#!/bin/bash
if [ -e "VERSION" ]
then
	zhmVersion=`cat VERSION`
else
	zhmVersion=devel
fi

# 源码压缩包不带 .git，也不要误用解压目录上层仓库的版本。
zhmRevision=unknown
if [ -e .git ]
then
	zhmRevision=$(git log -1 --format='%h(%as)' 2>/dev/null) || zhmRevision=unknown
fi

go install -ldflags "-X main.Version=$zhmVersion -X main.Revision=$zhmRevision"
