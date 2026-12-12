Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8035606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VM1BLrsf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Ew4yUD2b
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 81C02813F5;
	Sat, 12 Dec 2026 15:55:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FdYkehCCTm-e; Sat, 12 Dec 2026 15:54:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 479FE81292
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797090899;
	b=q7OskKnPFm52NPP5XlPMOUThZiBdhaFZmZkmGYTDaFN8nDW9PRm/obE7yT9ku0WY7iA7
	 ZGG42KchF29XWtInhUTA0i6z5FavJah0QLS/V/vuphzChacjWC4rO2i1GLxkCTd94z4vC
	 GrGHxJ8HipA6sezLcnN6tCmku7nkhTestnG3joc8rMRmsrDV4fEZEo3hAo5nUF6fH0ycD
	 DWtv1YGfO4NWCxfjuWIvOyYY4+DwWK6nsyHBq8PIoxg7LAwxSxFX/kFsU/yrMcTbuoMVK
	 usc0aHDf29xakd2eK00HXdLtITOaapQ4gh5pqKm5vdNxkTcwaJuw+VijJ1vrO677k5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797090899;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=qBT/d+6VuOxhNg9eYd3OBH0tMfIm2tJnF2g87BBSEnQ=;
	b=GRHW15IKHKmHV1gr5cJadwuKPuiurqUdYrP+Ph+zcUJW7j9GNVCTr5kgxswy+iVFs8fd
	 2BLIg9mfxARc8LGlVcPND35WloMnw26JV2QX2h25mDhQL8prcnY9Wf42pKDj4b8ZvUI0A
	 TrHGzP2jNQlkz2nnnt1yBYW6jbkQu/hj071lPqvSCMUoMOg+LcvCg0e5yMoJH9rPcat1L
	 USx0E9IxB1FdtghWETklwbyHd+QC5oP3atS5Y2WV6rL5lMaFpwx+mazVTL5h71ElmwqeU
	 erPK2J0E9+VHmJVDuvplTzMdrIboLKFuv2OZ2vAZhbRFhl5NytGpAox1ZMJJTnTSkEA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797090899;
	bh=qBT/d+6VuOxhNg9eYd3OBH0tMfIm2tJnF2g87BBSEnQ=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VM1BLrsf6FURSGBS0YvISNGWann5j47p6de+ibDVjxC3wItqQ0SQW7RZt58VX+uuv
	 uwkrOrn2HUIcQCrQ6Xt6Nl1hqD+cvYFOXVHWTgnOpKryySh65NoMN/yhfZO7SpmJis
	 RKAGOGeHrVvbL8gqB+zOWNA1FBWleXAi5XNMcwiEegefm4eI3NlM5+DyhCiQceJO9O
	 2CdsWAWsNwVjdGbURvTkC/5LppZ3t2noiK7HWapBpCQKopG/uJYAtF0mEIWDdzIOsJ
	 x3a5zQaIpjmwM06sAuvMkSEH3uCtG9aYECwIES0Qps1HcKUrIs/Q2A6JKJ/J2QIuIi
	 THwO0OJ7RR0Qg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 479FE81292;
	Sat, 12 Dec 2026 15:54:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 10A8B750
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:54:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F3430400CE
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:54:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wV8qECvB6-ty for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:54:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 44C8E400C2
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=213.167.242.64
X-Greylist: delayed 376 seconds by postgrey-1.37 at util1.osuosl.org;
 Sat, 12 Dec 2026 15:54:55 UTC
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=ideasonboard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com
 header.a=rsa-sha256 header.s=mail header.b=Ew4yUD2b
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=213.167.242.64;
 helo=perceval.ideasonboard.com; envelope-from=paul.elder@ideasonboard.com;
 receiver=<UNKNOWN> 
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 44C8E400C2
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:54:54 +0000 (UTC)
Received: from neptunite.hamster-moth.ts.net (unknown
 [IPv6:2400:2411:160:2f00:eff2:72cb:11d4:3b78])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id 8271FC64;
 Sat, 12 Dec 2026 16:45:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1797090349;
 bh=BK1ept3BWwZzvCu8cX+/NAUaHASCFZQUxLPU9XwEMRY=;
 h=From:To:Cc:Subject:Date:From;
 b=Ew4yUD2b6yPBQ6rWNw8cEj1ss5BXxiL5aJM9b/f/AVQbfRV3VRIv4NFFwkLrh2BEy
 ghKqAY3BRoRB2N6AG4vLsibOem+35qqgAL11txmL+QmcVYAZzrPrcbAbLJ76ZlZjio
 RMJ6dcoopb8qBOfHBkOoHPxZAgyp8iU0zcxyKJVo=
From: Paul Elder <paul.elder@ideasonboard.com>
To: buildroot@buildroot.org
Cc: laurent.pinchart@ideasonboard.com, sakari.ailus@iki.fi,
 giulio.benetti@benettiengineering.com,
 Paul Elder <paul.elder@ideasonboard.com>
Date: Sun, 13 Dec 2026 00:48:25 +0900
Message-ID: <20261212154826.637311-1-paul.elder@ideasonboard.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/raw2rgbpnm: Update version to fix sign
 compare errors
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the version of raw2rgbpnm to fix a sign compare error that has
been showing up in the autobuilder failures:

/home/autobuild/autobuild/instance-5/output-1/host/bin/mips64el-buildroot-linux-gnu-gcc -Iraw2rgbpnm.p -I. -I.. -I../include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -Werror -O3 -Wno-missing-field-initializers -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -Os -g0 -D_FORTIFY_SOURCE=1 -MD -MQ raw2rgbpnm.p/raw2rgbpnm.c.o -MF raw2rgbpnm.p/raw2rgbpnm.c.o.d -o raw2rgbpnm.p/raw2rgbpnm.c.o -c ../raw2rgbpnm.c
../raw2rgbpnm.c: In function 'read_raw_data':
../raw2rgbpnm.c:173:36: error: comparison of integer expressions of different signedness: 'unsigned int' and 'long int' [-Werror=sign-compare]
  173 |                 if (UINT_MAX / bpp < file_size)
      |                                    ^
../raw2rgbpnm.c:185:23: error: comparison of integer expressions of different signedness: 'long int' and 'unsigned int' [-Werror=sign-compare]
  185 |         if (file_size > UINT_MAX)
      |                       ^

Signed-off-by: Paul Elder <paul.elder@ideasonboard.com>
---
 package/raw2rgbpnm/raw2rgbpnm.hash | 2 +-
 package/raw2rgbpnm/raw2rgbpnm.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/raw2rgbpnm/raw2rgbpnm.hash b/package/raw2rgbpnm/raw2rgbpnm.hash
index 5ac2c4fbf5e6..1ef6261ce38f 100644
--- a/package/raw2rgbpnm/raw2rgbpnm.hash
+++ b/package/raw2rgbpnm/raw2rgbpnm.hash
@@ -1,5 +1,5 @@
 # Locally computed
-sha256  3d0df8cca5f3e1fd45c9f1e76344413ea58a753d93b9764272dad0498a482cfb  raw2rgbpnm-f28b903ca63b4c221dc011df5edf1d51eea533d7-git4.tar.gz
+sha256  1fb6d97eb5299f264f638348d1eb4af199ccf6d3f0c13f136d99622db275da59  raw2rgbpnm-51747111871456a3926ef46bbc60449f1fd90e40-git4.tar.gz
 
 # license files
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  LICENSE
diff --git a/package/raw2rgbpnm/raw2rgbpnm.mk b/package/raw2rgbpnm/raw2rgbpnm.mk
index fc6d9064a0fc..7f2fa9444a96 100644
--- a/package/raw2rgbpnm/raw2rgbpnm.mk
+++ b/package/raw2rgbpnm/raw2rgbpnm.mk
@@ -6,7 +6,7 @@
 
 RAW2RGBPNM_SITE = https://gitlab.freedesktop.org/camera/raw2rgbpnm
 RAW2RGBPNM_SITE_METHOD = git
-RAW2RGBPNM_VERSION = f28b903ca63b4c221dc011df5edf1d51eea533d7
+RAW2RGBPNM_VERSION = 51747111871456a3926ef46bbc60449f1fd90e40
 
 RAW2RGBPNM_LICENSE = GPL-2.0-only
 RAW2RGBPNM_LICENSE_FILES = LICENSE
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
