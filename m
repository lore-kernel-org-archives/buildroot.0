Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D98606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mTV3r+vf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKTvSJbq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4ADD82049;
	Thu, 10 Dec 2026 22:39:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jQ6M9eFv39um; Thu, 10 Dec 2026 22:39:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D291D82031
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942368;
	b=dbEkWFPeF8rLDw/b7cMFlvbQoWqsa7ObtshJWptLh2FP7lkWUd8iQIaFi6uS5XWNWmXq
	 xe2aw2LSM0f07lClDOlpOxtF6tPIpcln8hygCZCOeB+4L4VHjLQ/+vaQGJmDMCfWPK1a7
	 nc9GKUg7IrPVjrQgy31FcjebScmVsge7DJSdWmaR4JODvxVPk7Ko6TDKGgSh43lTJSJR2
	 6pKiRN+Y1FZc6pBVz0oPjQbO2znbnMjRxYdndtI6xoO52UPtIkVvzfVznqS7+ewiafjft
	 /B4/GBVfYY2/Aq0Vo8/moFBIdG/11lX7hjRBeegUVRrJeYbz09cSkVANtQ41pG9hCvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942368;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=G8hAqGlk+9414Gs/oj6eGbHwfBR9jPffePrBYMONZ1w=;
	b=hUy+mQTPm64F6XqN2e3Az6hXswpOGA6CWnG4GO0QXQd32patjAJw7jBoj+PPUnVt+mIH
	 55Eue0x/sKaoNPVtZYeiywkgegUXbvIdNIeNf6jVeH5EpXIetFy+3+h9t73D/dhoxWAuW
	 fWi8KW5uGmM5CBf4BmAr+8utuev33SO2cwGO4kNyQIz/sUYLGUXhzBtmuWFmNna6hSpSY
	 soQmyMdphMTkVnIHlpNptcHV3AGo6DTjxzJi9CLIF49uXuyyHE5JRgldTqWdEtG1UDt3O
	 1pE8A/NuY7faWyzHgF4vwLzg9b3pURXz1WQofsixybtkUcu6PfZK4ej3PlMo3glD0wA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942367;
	bh=G8hAqGlk+9414Gs/oj6eGbHwfBR9jPffePrBYMONZ1w=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=mTV3r+vfgZlWRw5xw9zryoFhwdwadW4ENu9izQ4hYfOs0mY4LmUw0ixSDA1H0pWmh
	 8tTRt+1vxGamtUklrBt0zBrmUeLE2QekV/bip8TVf7bBo5msXhapO0+jirpUSf7KOF
	 KAjEFxmGXio5kWeGu08jDXcj/O9kFyrV8bCf3obic4dpuO8hLKXDjww3UaLNvgf0W6
	 hm8itW/loAnSsbq7VwIWWp7snDVyDhzVu0Eylnd7hH+i3cqscXvEDcfRocgxcJT6v8
	 rK5L77CVywuj4e7wuuLNWUXGLfG+VZmiZR1/WL1ntdHFmLHUiPc+4tj5J0oA+IUKNE
	 qxrhHrkrz04FQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D291D82031;
	Thu, 10 Dec 2026 22:39:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E03D364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1F14940DE1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xjg4DqzBOGrY for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 26EF240D99
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bKTvSJbq
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 26EF240D99
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:20 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-862a5b64755so213016a34.2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942359; x=1797547159; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NzjtDqSk0bDg23pBQ3h57yPcyfInV2ytYsoZZCoAOpE=;
 b=bKTvSJbqCo+azBRsRyrKLaWtE4sik3i6Yy8oZeP0ah2/52ck1Bj1TPqHrVYiPlj2aO
 rFj8VmlTB9EPbaqZBlOvVTczBUZqCZUbXU/D8Y+H80GhrJ8j2yA1ruFOlqS7VMH1e58U
 2o4kHCvUSKK+XxQvVKjqRJLNHFIwnlnzDuntReLfLcgtfbT0SrSPN2D/7BisbQCalu4H
 qE+PuYwtDvPDNeIMOxPsVw6Rhhpr07jtUJ3fgIggbWWhpXt8+4Xv1fLtJPjGJQ2vjcNY
 3jKeUz9yZ1CB5JCKsri4C8xHM4wlRXiMYH4l6h7a90WbGJHarHB1gUnz97XlBDnRyao4
 unXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942359; x=1797547159;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NzjtDqSk0bDg23pBQ3h57yPcyfInV2ytYsoZZCoAOpE=;
 b=SAT6eVcYNrm/faVlzw3LneysWg+k1lvYxyFXblqytsdKVdLsrrSehbNpeSIni6UhzM
 sIFJAM26M/uj+I7t3K0Y2tDy03VQr8J8jgt2h9vA0H1sc61XNhO7SDGhDdmM0aUsdLqd
 6yRkaaREv6okTpGkHKBTWIO5eRx1JsGXYG3GSOv5BKrv53kbHL/fCIwedx50DNM43el5
 7uEisHIWSlAT43LuzeylIUTSVey+CWbVK42PdQiScBOKGd6wK2IUeHaA5GiOzK9aDGFY
 U4lAZryUG/LxLAP2MsHrvsY7JS21CAZw2RlL8V4JbVOwIVqy8UIUy4GU6ma+mPVFNBRc
 u+IQ==
X-Gm-Message-State: APuU4Z/slDTsW/yZ/bMob+QUcKa5fqSByVW/1vlc/VXJoK/TYWMyeAq1
 mnVfC1Yh6HGha5ZOOpAOYCHVDxjx3zduchbuAqKFnoA+Z0WqWurpbJBc4r/aJ3MYBaY=
X-Gm-Gg: AZFdTZcHpMaEzRaWVJDplkc6N4YqTjGzecIadiT2wUZrjXTSgPcQTtOHCHp+/rsV3eA
 VqR0pEl1/KA9EnN9dHDfB3XZfANwpSTGY8FLqd//ibKdve81todWLtpBBXJ5IFzlML28CPeTacH
 iVQ0+2R1U35aP4h8qAWwepnFIa+ylxnzJxFQpPHlp/njXzdGa6xlIjiZ2IaZUYVuoJOn6ffVXSu
 OPm1B0qZR8XWGdhCBqq6NBVCNAgjseId82qK130BooMvyt543TmK+NvTL9PvhSUMCc3jzYTTyXF
 3KkQsECq9S69t3EweexDDtJ4y2nnNlvXXUzuKj2PmAPW6Sq7BIHsCMVYs3Yl1IcCTNX4CeGVqrU
 WIDneBfhvXq3kHzNQxFdR0VbhjoV+MI7+2p+6V8+EXWKQ+EjfZIZdjB12isF2y4iOHc7iB0i+md
 KSyium3fApM6zYC+F1C70pqBIDXnT5DDVcQwh54lOq6CmuGJpIuqD3a3vymZOQw2AC8unV+fAub
 vF42dHctaVKLUpt3O2ZwzfbE/wtaZclHqaztfg8DwjqbNZbc3qTXW24oS502v6/xwSzSHGAoZay
 8nU/5auxozwm+6yKbYLaiDfwFcaqzM4BUZn6MJ+UZTLMVivgVfLsGP78N5+7XXDZhzkz7/SoQl8
 0DXtLWBe7AtnVLXgonqbubAFd81n53byrN25EnRbHIPT4iVGgD8gq249aCO9p0JUXFtXRlHBcMP
 iQFZv+k/843nuwVkQKItbYyim/sTERK93goToQ+6LbVUMRdrKiLVIFSnAxeii7/LzR81Swp//Lt
 Xh7IpMD34gBD/pGzQRSOKW6
X-Received: by 2002:a05:6830:2b23:b0:863:a948:27f9 with SMTP id
 46e09a7af769-8645bf1e510mr1190941a34.15.1796942359191; 
 Thu, 10 Dec 2026 14:39:19 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:39 -0700
Message-ID: <20261210223840.3536640-25-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pysmi: bump to version 2.0.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-pysmi/python-pysmi.hash | 4 ++--
 package/python-pysmi/python-pysmi.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pysmi/python-pysmi.hash b/package/python-pysmi/python-pysmi.hash
index 0d7854a4db..6d1e015546 100644
--- a/package/python-pysmi/python-pysmi.hash
+++ b/package/python-pysmi/python-pysmi.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/pysmi/json
-md5  c790e3c8d1f825d7557889ee40b94593  pysmi-2.0.0.tar.gz
-sha256  9eeba85ed59c5de38f512fe9858ce3332864526f7efc8135b3e3f552666cf79b  pysmi-2.0.0.tar.gz
+md5  6735bce3b132482815073e6e62632977  pysmi-2.0.1.tar.gz
+sha256  4bed6a7fa128cf09feea28d9b42ef40c78df3cf9c1088bf5a22ea401afdf7a15  pysmi-2.0.1.tar.gz
 # Locally computed sha256 checksums
 sha256  72bf37e11cd6e07ea46ac80eec46f2d72dcea5956bf0e1482816dfdfb7e40c4e  LICENSE.rst
diff --git a/package/python-pysmi/python-pysmi.mk b/package/python-pysmi/python-pysmi.mk
index cbed8167ff..101b5ab327 100644
--- a/package/python-pysmi/python-pysmi.mk
+++ b/package/python-pysmi/python-pysmi.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PYSMI_VERSION = 2.0.0
+PYTHON_PYSMI_VERSION = 2.0.1
 PYTHON_PYSMI_SOURCE = pysmi-$(PYTHON_PYSMI_VERSION).tar.gz
-PYTHON_PYSMI_SITE = https://files.pythonhosted.org/packages/ce/69/5666ed49ca34b418c3fdd9a6d7754566193ae0b9d2bc4b695ade7ef85b77
+PYTHON_PYSMI_SITE = https://files.pythonhosted.org/packages/12/63/f9a0a86e8778194a60a174637c399f03a7917634e88c7b8dcee243d6f6f6
 PYTHON_PYSMI_SETUP_TYPE = flit
 PYTHON_PYSMI_LICENSE = BSD-2-Clause
 PYTHON_PYSMI_LICENSE_FILES = LICENSE.rst
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
