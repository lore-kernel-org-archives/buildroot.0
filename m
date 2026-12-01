Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA59606A330
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 18:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mmkdEHYg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=fLS3ZyS8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD6BD810EC;
	Tue,  1 Dec 2026 18:21:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WLfVo2tDfUgd; Tue,  1 Dec 2026 18:21:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 073E881110
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796149289;
	b=SbhPSfqdokt2saTGE1PM8CfhnjiXlgMl1ZbyMKTp5drPFaBNjhw7XOq9a2+fJTwSe4IV
	 wLvbcnOZmYikVz8KLl93o4ukLfh/Fg2mpGz5jtq8BHnV/gS1J/e1HPw5PZamiISw4XYpm
	 UMQ8AnG3j+knUhZbydeh7Be/2Mj+SOg554eKXV8RASJug5h+lxLDDG3koEA31p9G7gc7m
	 w+1HLMTD1umpdd/20pqVPxI/DgZzKTrCWp/20EnCEKeyODcMW79LSpH2H/egMe4WL1Y3o
	 hfUUfez8HSA7nsoFaZ2R5GvzTPAD0hQiULiNvYKNaksCkDoFIB7zNEqVABfhRm1be5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796149289;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=wYWmxaKeO4EuIFpiAHGt/dUQ/PBcJ7mDWai/VeJbhN8=;
	b=XmD+qV23uX/lm2uWpZVXF/qWWOEuKvH52CxxJxMQuBsJACHrTt5hZPWRYug9HpcLFsd/
	 oRR8oHOUkgv3Vl3Det+jjsSereywYUXxzRk+UdChmUkupVMc+XQNgdeh5yXvFlB1HxxE3
	 IAseboMOCG0bUtJ4AnahdCxcp8UZPfn9K3F17bDksMUd/Lv+KkmZHqjeioc8OaHq2+Gft
	 9WPpRCw8cn1/bEAnXzjny4F4udehf5qDlfMf4Py5DtkgJPQaf0D4RBzPfsPXYFOWsovwz
	 KHdJuHPGtn86YDVVePgDVgpJRJ2uYVg0LK1MMOweTVj6OtKDVepsyPTwqSNDHwF5BFw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796149289;
	bh=wYWmxaKeO4EuIFpiAHGt/dUQ/PBcJ7mDWai/VeJbhN8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mmkdEHYgItYPw/c7KNIm6X9Ku5jvfme9ekIk0a2aWsWnBzfaUETnPk1wYXntOzjCK
	 HYpDn5IkswwHipbDpKCs6hZp9//NDdqAZz8hpB8IF7Kvorw4dvU/DQm3xnqx7hA1eU
	 5ZqWjPqUDNlGCpRVt1/s5gV3vyAZ10zFoTbtRKo4y72KNaqOz529bt0kor+NoTnx9U
	 77IcmRi4eR1FwJ73ffbTPYfEF39CJs9vaooUBCwittZ64M6VZEpMFWYdg67e1fcl10
	 K0JCAAOhrc85+nzJ73h7ypBQYwCZrrj9pCIj6ZAgPKxc0tbHKMDMiG3qnmXZJMcZSx
	 R6c9dIcptuG4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 073E881110;
	Tue,  1 Dec 2026 18:21:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C43D94E0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:21:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AA2BD60A85
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:21:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XT5WlMA9bn33 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 18:21:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 13A0A60A7D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=fLS3ZyS8
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 13A0A60A7D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796149269;
 bh=wpgUjlFP2PoVr3JcTICRPEbiYcStUnrI/WMYXdsw7FU=;
 h=From:To:Subject:Date:In-Reply-To:From;
 b=fLS3ZyS8agRkhgndubWM6uY8DIO/4fbWip/vylZuuODP8tVM+9fSM+Cw7QCsYZEaq
 siY5n0xk99CXHybBf+wQeMp45Jj65CNjOrLmAzubcjHepdDPKk7KJQg1AglTBs1RyI
 n3Zy26UzKffZEOwJ+s6a5bgjum9/sXUbsm9hmpMHjLOH9Q9sBE5pEEIOXYCIOIDIzz
 DvIs4cPbPxkAZomNoRS4uK/tEdmYOCCb97NIaZghZddK88lAzxl0rBg9LTxBAE4aU0
 QFy8N0mOkibu91TE7xIfI/PIal6Jn8UgY147aEmPQcdQbfBVj7CT8Zy13DbiIKSigs
 b7EobQQfx7WFA==
X-KAS-Sym: v3:f51bdf72230551df:WfUsPrVOjUbX899a+PnDFs/K/iyNIqQbaf66wfHdye70c
 uDN5huU7M1S6rzLtiAdqshiVJJ68p3xWSMNi6NhJ9eUHyI/xVidJKZk2VuztSf+icJdyz11CQ1v
 JWhRhTf3ZvU1qMk5tSkNqPwJOWsPH7Qo5iWBafjdKNdNBOUBL+VVET2eKI5Mq1Fg7OI3FusWC5F
 norNdGq2rMiLUNZCJbXvstP4vKhPhp3Aw6qdVYcOgNvlGPFmXolki0/ohNF7NUi+Ah74erFZ2+p
 KIhgo+ZPkAxY/Yxjvn8Ai/4kzxKQdQ78RsPrNZhGV0IWCE0RAQ846ZBrfyuhycTotD2js6Lw==:
 lIX/btWPHffiUG/5qfV53xRmQPaxA4SIDURfFtCHtpqzp0nsafvvNn2A0RXAU6oB08wP62aymMy
 Px6gqTh+jPOTdSV5PJlJP1XY6ShM3krkCsAbQ4EK9/NjQq7PP3B8foAo//64mW/k1mqRvtONYMH
 NqtgJUl8ErxGw6EaQa3hPzqqc7glNO3S/C0TcNCpCqZkUo92VpYxOlB/mEv0zHIOYLAuGLgci02
 HLds1AZ2PWe14zHPEFjEEuHTUvztkuCjVhLlEJSZzXrFAgm+4afhbe/L1PRuPnUe1CofI1Avw3v
 SwVEdZgSJMNuYqkdJ2SQUwcHSwqpowS32um9cFchv21kv7U/KE6PGWTg5YBrb4Aml88bKkYztow
 f9awjaSToVj/waZgFGVowkltxRHavjwDpvlkcIS/F32w/yw7yfPDwowBWWGazXBQ5gKo802R4EK
 BgJjWXDBbWE3D3gW3GIO9WsSrDN53La65BprjmFqlcAcGoiTUg9sySIlrJHOgeDKtY1krNQcwy1
 0ouzoMaJY6oIfrW5DjRP+7esBwkqbWUKWwBgKCeW87RFZsOI43eZQKgtDGTNgpXwNP4rP3LUFWP
 39k=
Received: from fli4l.lan.fli4l (p54a1be41.dip0.t-ipconnect.de [84.161.190.65])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id BE450A4C5919
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 19:21:08 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:41326)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.2)
 (envelope-from <bernd@kuhls.net>) id 1xYSTU-0000000059Z-1UhS
 for buildroot@buildroot.org; Tue, 01 Dec 2026 18:21:08 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 19:21:08 +0100
Message-ID: <20261201182108.76365-3-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201182108.76365-1-bernd@kuhls.net>
References: <20261201182108.76365-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 3/3] package/kodi-pvr-mythtv: bump version to
 22.3.19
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/janbar/pvr.mythtv/releases/tag/22.3.19-Piers

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/kodi-pvr-mythtv/kodi-pvr-mythtv.hash | 2 +-
 package/kodi-pvr-mythtv/kodi-pvr-mythtv.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-pvr-mythtv/kodi-pvr-mythtv.hash b/package/kodi-pvr-mythtv/kodi-pvr-mythtv.hash
index cf0b8d523f..4ebb6b86d2 100644
--- a/package/kodi-pvr-mythtv/kodi-pvr-mythtv.hash
+++ b/package/kodi-pvr-mythtv/kodi-pvr-mythtv.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  053b7206efe1c2fcaebd83176ac818f74c61c57417bf2fc9bc3837a7a08ea3fe  kodi-pvr-mythtv-22.3.18-Piers.tar.gz
+sha256  663dc06e0d5348ea4ea1d1bb23412133c6ec067f8cff629e7ea8d831233b1f44  kodi-pvr-mythtv-22.3.19-Piers.tar.gz
 sha256  310782e1abd43c4de6217c513e328bddf999d39302d67c6e05b10a59959827af  LICENSE.md
diff --git a/package/kodi-pvr-mythtv/kodi-pvr-mythtv.mk b/package/kodi-pvr-mythtv/kodi-pvr-mythtv.mk
index b18bca3447..3ae5ba7bfc 100644
--- a/package/kodi-pvr-mythtv/kodi-pvr-mythtv.mk
+++ b/package/kodi-pvr-mythtv/kodi-pvr-mythtv.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_PVR_MYTHTV_VERSION = 22.3.18-Piers
+KODI_PVR_MYTHTV_VERSION = 22.3.19-Piers
 KODI_PVR_MYTHTV_SITE = $(call github,janbar,pvr.mythtv,$(KODI_PVR_MYTHTV_VERSION))
 KODI_PVR_MYTHTV_LICENSE = GPL-2.0+
 KODI_PVR_MYTHTV_LICENSE_FILES = LICENSE.md
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
