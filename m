Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA041606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XbkM6qAA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uacJVT3K
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A840880E1A;
	Tue,  1 Dec 2026 02:01:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NydhMNErmdli; Tue,  1 Dec 2026 02:01:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D1EB480E2B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090484;
	b=CyXKKV9GRzrsVz7u2AmldY4umYXUq6FpYoUNUsz9IjXgBKalTxBgKrPSudZjyjhkMZLl
	 GE8I/lJWN5DdtIROFj47aioIiLnXDcm26eXfx3dYAvNhACwL6OSQEOTf/rEe+kPD3WOrZ
	 U2JEAioaqCC0+KYRiRcQY2X7iAV7CuCdB/RnVhrD2ehsmoilA6Gfr66JbwuhrC0H+zDZe
	 3tv2v8gYJghELLKZNFBdsm36qECYjkX5AQ1BtVBJnnAUAbtXHMc6hrmTHjICpwyvLue9b
	 /VLmwqXcsN8cYsCl6JKpqdHf0Y+n2xAX4vP8hmk6MlGlG2HOeBamZJ7XNDH0M4SdeIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090484;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=1VOYsBSLv4bXlg0muO9OVMQJELo86VD0FoK83PH4cCg=;
	b=csjOw9OolI2hmaVS27yxVCwFoQ1JrGBVLH48LQqzIr3Y+UAKF5RFX2tqRMKDW3nNZPPb
	 hMJDsPAY9wrO3jSUZSQfIRj1DcqaxwEFKV33aQi9ezZk3d+96y+xtJRzQZ4j0CVIywB2M
	 Ni+s05HUga+wx9sxGfZOIzQQ6d9EizjQgKVEgBj581YjvmpJAaaBQznJQe83GSmhkfgYZ
	 ppKLwcy4pezRt6EbWJcFNxHe/n28rjhvDSSMtQQ7RtWr7EMOJEZCOXnNRTNNvUNhV5G5G
	 2A5GaiT38dzxdhfa3Al1o4VQyHei1vImxdYvR5PqIi0uuEMQjSBsvXWTMN7TPrHVn4A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090483;
	bh=1VOYsBSLv4bXlg0muO9OVMQJELo86VD0FoK83PH4cCg=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=XbkM6qAAKg64vKoh1vWIKm1l7en//8ynZOiIgxm9pfxzaNC5IfK3vVTlCgKeALPNE
	 ytw10nEa3PwX/RuNM/ThghVV+yfQ2DxqNuOITbcw8QcdcWgLqTtqaluYnMNPULdW3i
	 QMd2wU4FAmac3D1bPwgmYJwVY1rF7vrafgnh1lSbJk99f1a4MKH141/uvOTGrMYO+W
	 rGB2rkKnlKh410Y8pn0DicNLaldBwnCzXEL9FBQ/Nxwi6x/aGO0EVPR8vbRORoWNpt
	 8uYL6vAN5NnG62uNR8mhzM7znfvxtSiGympoPSRZ529Qqc2YOWTu0prT10ZKNYW+8s
	 Us+BSr5FUNJQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D1EB480E2B;
	Tue,  1 Dec 2026 02:01:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0FF0F325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E968C607FD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WeMohchBEKPf for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D7675607F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=uacJVT3K
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D7675607F3
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:20 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-717080a2d50so10383692eaf.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090479; x=1796695279; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MRBdjZ+tY6+dHjI/ITnTYw7ZFfCaJfJEFRHdpRXmHvQ=;
 b=uacJVT3KPkOEaoPGHacjJehXi1LR/N8W2bbDjAFpUlUoOlhLa0T64+cgQi9Y4I1I/h
 Ti+SHzAXyUHn0OxUVSFd+Qz9T89HZmyJ/ZYr5lqxj1VXpnAmq5R+ZO6isxIDwtXnWoYu
 RJ1GdGQqIf5YDNqw9zqqdnWOR+RRjsaQ1rdSU9TvMruSt1NtcNbPJK/rXQQnVp0jan5B
 IG/2WtFeYtY5MSlYEZ1z+o5lTOCJuy6ygEBnXrvPwOFm+HY7Gip7P4ePKUy0J0TocMjL
 8MnjSljKL2a6W12V6QCuabJyUhjxGKZ5d5mpgYGL6xCnophQffTbmLV4ZTXfdlpBN3UF
 E21g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090479; x=1796695279;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MRBdjZ+tY6+dHjI/ITnTYw7ZFfCaJfJEFRHdpRXmHvQ=;
 b=J4VB7NyNKJBTIQHO50JyUrBcqBo/N5QC0LsRKvgnC2z6xCmkuq6+voRxx4Ugn9TRUt
 C3ECa5T95nwzbp9fPpvTqaifgW+7jUQERegTuDxOIetTHeQB4qxKKWgB8Pzldk4wSjiF
 i6LpdIUrxLubYEvRj4UxE5Ud+L0tfhxkQErcjcCNON8/ru2ydUmXgZTZHdYnnId+4tKm
 4RgDgjTOR7gSbqkI1See46bVMe+gWtTbh6kGJ3A8hNOxNtlfChWIyLcr0VJylALPDPs+
 4208eGWOazWpfUeUiNhFDlHjtc9szW8qSwW+C7zqeB3YMOLDaIZ4UXs94DCNe7+MgOOB
 J1QA==
X-Gm-Message-State: APuU4Z9nkChztRnSahjtCcYC+6FVri14Tr437hGQxXXHNdz7m/pEO7mR
 yQjpZ9L9Ub6wN/Dsn9VdHB9ZUekahDmUXHuMuaRMjCN4SlYMcoy6va4P7U1kC6XC
X-Gm-Gg: AZFdTZf1RevMct1Jun2NCBIKw0xKHntkJCP/iVAgkt3hx3LL0xmkB7OV0P2HKqxKImG
 nXWMZ6oBH9O04/qd+pF1+vYGqyet5BD57ZWMuzkpY+2mmnxYjJ5tfHm8jVVyhag1VX31L1xobCk
 PMm4PHhLTuuDj0kRxQMQvaNmW+kqrq9KrNcQEt6lBojTFJ/j1UZskfUI0G2Om+hjdTDqsCOGO6i
 8idS1zgq18xNRTiS+S9qtMMJ9QDgmrtTSc/ymDwirqAmqK7wnOdZ0gIx8BgtY+H65kYQTjO89FV
 NSteu/lcLucChZgEGBRcwOEUjvD3dNJJWXom4YEGk0m2wLa1gSJzCCSD9MpULFk6r/xK2xu5fqj
 jNSXWniMPDRVDNt8xzqkHnMvDOecgphbHXIcjT3xMVSG5F1gQio2zt/L+onBjuvI2ZLxVrz8xJa
 HnRxl5YGn5d4gR3f73H3fdyj3xAHoaA28phiMVmY1d9v2U5JofOpLoAkpN7341DWI7xWmjBER0B
 HbPfz0DkKpUYWQX2tfRZQYMt2xYUj/QVcND7mEFlN8MdpwR3Wj9Xt/SAtJdcbWsO0IXLFuuyXKJ
 cYi8IsogUjY6IHHCyYQuMq/3XgcB35S+cSse1Fe9ytZrK20uWIyXdK8+WY2DFWrwZDVDzBmKwCv
 QJfg8ZCuDDqfrdeUgOsg4uklBv+7/ppww1pC0/kojMcaDqoW20vGB/rAii1UXx6Iv6iDa3egrTr
 zM9fuediY55mobI1rQTUcgr5asQBsCSZUr36g/7IM5jKnIRVfdYQ04zYHUJwLxwRu76ov/2eCS3
 8z0
X-Received: by 2002:a05:6820:c7c9:b0:71a:eb81:3bb1 with SMTP id
 006d021491bc7-71b39510135mr24447552eaf.56.1796090479336; 
 Mon, 30 Nov 2026 18:01:19 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:27 -0700
Message-ID: <20261201020116.1873731-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-aiorwlock: bump to version 1.6.0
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-aiorwlock/python-aiorwlock.hash | 4 ++--
 package/python-aiorwlock/python-aiorwlock.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-aiorwlock/python-aiorwlock.hash b/package/python-aiorwlock/python-aiorwlock.hash
index b68839dc21..3013ec236c 100644
--- a/package/python-aiorwlock/python-aiorwlock.hash
+++ b/package/python-aiorwlock/python-aiorwlock.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/aiorwlock/json
-md5  10074451350706f9e4150d6ee497a6db  aiorwlock-1.5.1.tar.gz
-sha256  2729c77ec736c8d85ec305aa3827a50394fd8c6d823f4404d301cc8c59a4b7f5  aiorwlock-1.5.1.tar.gz
+md5  fd9ba18538cc4788f1083ec10893cebd  aiorwlock-1.6.0.tar.gz
+sha256  267c168e8e2804f17f3137a217015885e049f464afbedea7008a5c2fa1e2195b  aiorwlock-1.6.0.tar.gz
 # Locally computed sha256 checksums
 sha256  fa99ee9d7727194a9f8994c67d1948dc42e8e00ab809fd4a47acfae119d11403  LICENSE
diff --git a/package/python-aiorwlock/python-aiorwlock.mk b/package/python-aiorwlock/python-aiorwlock.mk
index fbb6e6ff86..a8025573d5 100644
--- a/package/python-aiorwlock/python-aiorwlock.mk
+++ b/package/python-aiorwlock/python-aiorwlock.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_AIORWLOCK_VERSION = 1.5.1
+PYTHON_AIORWLOCK_VERSION = 1.6.0
 PYTHON_AIORWLOCK_SOURCE = aiorwlock-$(PYTHON_AIORWLOCK_VERSION).tar.gz
-PYTHON_AIORWLOCK_SITE = https://files.pythonhosted.org/packages/6b/65/316cdc82c1b92953235ced1c71a3763f0cd9273c3bec5db60bdb5ad59bfe
+PYTHON_AIORWLOCK_SITE = https://files.pythonhosted.org/packages/5f/ee/1967e9d2bbfc7be9fedf7607027c8f05bc7e088b7d455552e42369e9f831
 PYTHON_AIORWLOCK_SETUP_TYPE = poetry
 PYTHON_AIORWLOCK_LICENSE = Apache-2.0
 PYTHON_AIORWLOCK_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
