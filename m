Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D63B606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 11:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KNktQKTd;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=umbiko.net header.i=@umbiko.net header.a=rsa-sha256 header.s=mail header.b=trW9f/u9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5757B811B8;
	Thu, 24 Dec 2026 11:59:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NZSd7hWpBZAm; Thu, 24 Dec 2026 11:58:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 967568110B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798113539;
	b=WDG6esl5H0WxuTLW1Ns+StOEuDNQ/mtfTlirnlPUTEJ5hdDob06tSew6QYhrb0ed8MTq
	 5zwRiqMOgLV/z1E3e7cdQYXmGnGJxBmXt23pJM2AJlfhl6VBtl0s1l/H6MCAZvIm5+mMQ
	 euHIhoj+SINSwMs+8gkJT+ILsP067lSpHSNQuRSkAL8O5mZA0VIK+QlZ4+x38ikXiw7Lt
	 X9KB/YGjerJngQPzKhBihLozdrvqDeXFOxdW7TzU73DKMhrPBdLsXZYYuZ/waBQICf+43
	 I5PGBs4gGnkvyU/CBN5QesIlXoK6z4seJpx7d/+eukzJB/dvB9ERc8asAyk9UxmF7KQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798113539;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Virus-Scanned:X-Virus-Status:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ra0L3anAJrHeDgxlQhQyR+AM6tO1x6/EZwH9q2QtZR0=;
	b=ZRYLzrBdJVStp7d3N/Oa7XSb1TAeDpqzMoLK2qt8lKxMTzqQLHc6Vc+55GUZ3OocqJrK
	 iyjv01uQnepb3yS7wS0K25YDqJKpYv/XXR0/BmwiGV0JvhytNvZZ5te8FPdM3B67sLtFJ
	 IW1gUvGQ2wKok0a5l0SmefJMo/DlfB1C2M9IQHQAFS5WsBQ6ivnvXH9j8Eey5ovNFBJt5
	 uB5MxWKCMCo7bD760oNJkXGFu/t+y82R8WXv10KbMI1M61y9OChS9DcLs0tguDN/X6kM8
	 hhZDM05nb2rc+LsZC4pz5EEJBs6SC0rWj1YTz6pmpCW7UnwNq6bYjPvy/U3wELN4qnw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798113539;
	bh=Ra0L3anAJrHeDgxlQhQyR+AM6tO1x6/EZwH9q2QtZR0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=KNktQKTdkoVhmzcEMtW1wDVxn1OrWA55BuMsirlmd+EvxoJ6lQCzyZ2lzrc6+B2Fb
	 48xWu7eboPzomE0ECpMucOlzp5T7IsYE50QNQIwlO3uwIF3xXbFmSgpMeaRCG/ToYq
	 yV+eRWwtaDbM345QH3VyujyBHw9t1b+h8IaLJKxD+JmUeX6UbUxNDHwF5KxvuUvOz4
	 osRe8tBKtYbELLGat15HlxzgJ5HZPjrbSS3X6RpBlTcdfivaicfur5goziA3UFz8dO
	 Tye+ou94FUbObnO75LsMLCfdDzlb33oDR/28ZbDO6lx4M5QFqi/xtVgXZrPrwRUh6b
	 zLZtZHGv5xDxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 967568110B;
	Thu, 24 Dec 2026 11:58:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 83C95330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:58:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 69E3060B36
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:58:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gxrf3AgONoQF for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 11:58:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C6777606A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=176.9.89.163
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=176.9.89.163;
 helo=serv15.avernis.de; envelope-from=br025@umbiko.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=umbiko.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=umbiko.net header.i=@umbiko.net header.a=rsa-sha256
 header.s=mail header.b=trW9f/u9
Received: from serv15.avernis.de (serv15.avernis.de [176.9.89.163])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C6777606A2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=umbiko.net; s=mail;
 t=1798113532; bh=GYoEkZ58HwAo9KQ9b8+AcvHjH8NJd6XOzg2TACQmWXs=;
 h=From:To:Cc:Subject:Date;
 b=trW9f/u9IScY3BfuIilj8iTHMQ0mIEJ/7S+Tgzfrk4iDXffZuH4hLtgRbKGoe0J2c
 +AahFAccuTHa8N/hSMNHM5TDuu45JQX9oMEuzY3g1joP2l4OUO8KkrTBT8wd9KZne3
 +RUMppy/5ThDtCoqhC5y3jVRHSQoA3UBvM6tE/sc=
Received: by serv15.avernis.de (Postfix) with ESMTPSA id A29D1BDE47F0;
 Thu, 24 Dec 2026 12:58:51 +0100 (CET)
From: Andreas Ziegler <br025@umbiko.net>
To: buildroot@buildroot.org
Cc: Andreas Ziegler <br025@umbiko.net>
Date: Thu, 24 Dec 2026 12:58:19 +0100
Message-ID: <20261224115821.188474-1-br025@umbiko.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Virus-Scanned: clamav-milter 1.4.6 at serv15.avernis.de
X-Virus-Status: Clean
Subject: [Buildroot] [PATCH 1/1] package/mpd: update version to 0.25.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Minor bug fix release.

Version 0.25.3 change log: 

* protocol
  - "sticker find": normalize filter URIs
* archive
  - use absolute URIs for files inside archives (fixes WavPack correction files)
* decoder
  - ffmpeg: skip broken frames instead of stopping playback
  - ffmpeg: fix data race on the suffix list
  - ffmpeg: fix inaccurate seeking in Ogg and Matroska files
  - mad: apply negative ReplayGain from the LAME tag
  - mad: parse the LAME tag of files encoded by FFmpeg (gapless playback)
  - mad: fix skipping ID3 tags larger than 16 kB if libid3tag is disabled
  - mad: skip frames whose sample rate differs from the first one
  - mad: drop the encoder delay again after seeking to the start
  - mad: drop the encoder delay of non-seekable streams
  - mpg123: fix stop after a change of the sample rate or channel count
  - mpg123: fix truncated end of songs
  - wavpack: fix playback of files inside archives
  - wavpack: pass tags from remote streams (e.g. ICY) to MPD
* player
  - fix spurious "Not seekable" error while the decoder is starting
  - fix ignored seek to the beginning while the decoder is starting
* output
  - fix stalled output after "moveoutput" at the end of a song
* queue
  - fix biased "shuffle" command
  - don't restart playback repeatedly when deleting a range with the current song
* state file
  - save after changing options (e.g. "repeat")
  - fix ReplayGain mode "auto" after restoring random mode

Signed-off-by: Andreas Ziegler <br025@umbiko.net>
---
 package/mpd/mpd.hash | 2 +-
 package/mpd/mpd.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/mpd/mpd.hash b/package/mpd/mpd.hash
index c430190ea3..523cb41dd9 100644
--- a/package/mpd/mpd.hash
+++ b/package/mpd/mpd.hash
@@ -1,3 +1,3 @@
 # Locally calculated after checking pgp signature
-sha256  6769b72126f1454ab50b99243bef257e2471f6f7a6193bb4ce0415a380a6cb25  mpd-0.25.2.tar.xz
+sha256  3903a4e4f10e2026a29ce120bdb2ecd55a8318f435387131faea54e5deeda95c  mpd-0.25.3.tar.xz
 sha256  ab15fd526bd8dd18a9e77ebc139656bf4d33e97fc7238cd11bf60e2b9b8666c6  COPYING
diff --git a/package/mpd/mpd.mk b/package/mpd/mpd.mk
index 9559da6cf8..6b568a0420 100644
--- a/package/mpd/mpd.mk
+++ b/package/mpd/mpd.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 MPD_VERSION_MAJOR = 0.25
-MPD_VERSION = $(MPD_VERSION_MAJOR).2
+MPD_VERSION = $(MPD_VERSION_MAJOR).3
 MPD_SOURCE = mpd-$(MPD_VERSION).tar.xz
 MPD_SITE = https://www.musicpd.org/download/mpd/$(MPD_VERSION_MAJOR)
 MPD_DEPENDENCIES = host-pkgconf fmt
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
