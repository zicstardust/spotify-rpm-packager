#!/usr/bin/env bash

#https://ffmpeg.org/download.html#releases
#Versions compatible with Spotify:
#7.1.5 - libavcodec61, libavformat61
#6.1.6 - libavcodec60, libavformat60
#4.4.8 - libavcodec58, libavformat58
#3.4.14 - libavcodec57, libavformat57 #No longer compatible with the current client
#2.8.22 - libavcodec56, libavformat56 #No longer compatible with the current client
#1.2.12 - libavcodec54, libavformat54 #No longer compatible with the current client

logfile="$(getdate "log").build.FFMPEG"

current_dir=$(pwd)

set -e
: "${FFMPEG_VERSION:=7.1.5}"
: "${TAR_FORMAT:=gz}" #gz, xz, bz2

echo "$(getdate) - Downloading FFMPEG ${FFMPEG_VERSION} source code..." 2>&1 | logs $logfile "all"
curl -fSL "https://ffmpeg.org/releases/ffmpeg-${FFMPEG_VERSION}.tar.${TAR_FORMAT}" -o "/home/spotify/ffmpeg/SOURCES/ffmpeg-${FFMPEG_VERSION}.tar.${TAR_FORMAT}"  2>&1 | logs $logfile

#tar -xf /home/spotify/ffmpeg/SOURCES/ffmpeg-${FFMPEG_VERSION}.tar.${TAR_FORMAT}
tar -xvf /home/spotify/ffmpeg/SOURCES/ffmpeg-${FFMPEG_VERSION}.tar.${TAR_FORMAT} -C /home/spotify/ffmpeg/SOURCES/  2>&1 | logs $logfile

cd /home/spotify/ffmpeg/SOURCES/ffmpeg-${FFMPEG_VERSION}

./configure --prefix="/home/spotify/ffmpeg/BUILD" \
            --enable-shared \
            --disable-static \
            --enable-gnutls \
            --disable-doc \
            --disable-avdevice \
            --disable-avfilter \
            --disable-programs \
            --disable-encoders \
            --disable-hwaccels \
            --disable-devices \
            --disable-filters \
            --disable-bsfs \
            --disable-muxers \
            --disable-protocols \
            --enable-protocol=file \
            --disable-decoders \
            --enable-decoder=aac \
            --enable-decoder=aac_latm \
            --enable-decoder=ac3 \
            --enable-decoder=flac \
            --enable-decoder=als \
            --enable-decoder=mp1 \
            --enable-decoder=mp2 \
            --enable-decoder=mp3 \
            --enable-decoder=mp3adu \
            --enable-decoder=opus \
            --enable-decoder=vorbis  2>&1 | logs $logfile

echo "$(getdate) - Building FFMPEG ${FFMPEG_VERSION}..." 2>&1 | logs $logfile "all"
make -j$(nproc) 2>&1 | logs $logfile

make install  2>&1 | logs $logfile

cd "${current_dir}"