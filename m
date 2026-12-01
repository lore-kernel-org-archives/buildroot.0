Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630A3606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=f5k12Ozm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yEtcI0f/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 33BBF80EF9;
	Tue,  1 Dec 2026 00:54:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 776nVQ1NWzbP; Tue,  1 Dec 2026 00:54:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 32DCC80EA9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796086472;
	b=UX5a+Eq//gXTHMojyW9J184/GE5oViU7qjXrAVBoJgGc2zzQfvymvjHhQdZl0w4/P9TW
	 OmBlnOMMv4F5jETmBHNx9NxI4QRF4FHAfI6Q1lIIR6tjGnRUsx9DPOB4Z6nttM0Wku3nv
	 flO8oMYJhUq/flNAHlJfnGv3JufuLGjYKTtCG3zUPMQrKV0lTjorUYfo2sPUc+Qj3TIle
	 ZS5qeSCXKpwXHA47AkENAFbNzsA6B7g55HouDIna4E99lSDUIle8WREB2BmDMcpdmE8CW
	 CsMN5xImMRTIcnLecLINz7bw/vnKFJr7WvonhQzCrFxU6WwMf9BlCUb1dIlxIyax0/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796086472;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=pqQN2SFZ3Yd8m+0u0ngtuSIFxD5WbGCu5Tskw6gcO2E=;
	b=hBI8ea10Cm5DWpWRUVdZ43olTh2LnYFUwfzsj0NrobVAPcMcIJnwQZmg0aIei++8ai9c
	 bouxQDVHMRz+eLR4xOTl7NjRHvpCoLzRodhFdDp/mTBQBPtUpfHaaGZqHJ5zzeuv+XIoY
	 69csa5Cb7Kq9c60y2EsMlzkMYCI06BfmZID9yJG28pDk51sqCM9vLeBIJe0ZVNiRW9mPG
	 sLnEux4cfkZ1MCom2Pil4qJ/uwm8tBDfkiEHtEk8O39rsJPOmhkpxYCQynVDpk/nz05Vn
	 KsyHZ99Q22HKDcNia93ImPK6/E5fxGrt/ywQ2E/rzeKAS47Es+L3qgtbY+/osmPntZg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796086472;
	bh=pqQN2SFZ3Yd8m+0u0ngtuSIFxD5WbGCu5Tskw6gcO2E=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=f5k12OzmEgr6vgexuZjjlvSe1oLNZfNNM8C+XgS0gP7Ty8JCMWSfnlsx01szlwcR1
	 al2I1BkRs+u6yVVGNmIjm5/VvIbyt11WQcDBlhu6eAMDYIA+BfEzGJ6UoDVIXJ9yTH
	 GVwwc8ke7poxI7HETsDobGLZcq4J0yK8JNk+BdUPKB0oubCqVwRPFikHPJH35DErCs
	 xuYRgReOCxceTmGFGQV+uaDgiHKCON78I2nJpQTBIMciYZdDnHlwuJS8xNHe/ysAHM
	 4lPKKm4HEhYd+muqv5/nz+9TM/JkmFMg/ODloO6i6bVgF7buJIZUkRUq6qjr4+gCOW
	 FmiK+xhckwpqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 32DCC80EA9;
	Tue,  1 Dec 2026 00:54:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C6E50158
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ACC82403E8
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zSqRqHZabTp8 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:54:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BD3C24040E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=yEtcI0f/
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BD3C24040E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:29 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-84a248254f4so6549718a34.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796086468; x=1796691268; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tGTC04b3he1I+zeMKPWCTzhVlbo3d9qdgqpZy0l+rjc=;
 b=yEtcI0f/Ra+aD53x8QZyH0wvyQS8YyQ2WwkbQrqjl55ZXFWj90ECrZ16J5gX1vep/C
 6pWFEvR8zdLmwTtdfhfGCUDgRNps7yoVg7Te9rZs4Y7ky7gqA3F+id4lM+zk7amM5LHy
 WKPBccey7Y6LIm6iqVHs9Fo8g9L6ywnQx3dLpBPBgyLYVQjSUR9a8bf3S5YiC2ZkHwZr
 U6fHU/R9oP9Y9mS8J8UoCQmUc/BmFhynZ5t/fF1H8Ie+eH3UiAeghXqLDeoYYcnWXi69
 ArZl76XnzHoJPgpWD1I3KxJ6FRmAZoV8CO0FrA/mlGs1Puke21vkB83cIKB4lDDIown6
 qhjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796086468; x=1796691268;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tGTC04b3he1I+zeMKPWCTzhVlbo3d9qdgqpZy0l+rjc=;
 b=WcRmkha4ddLEWM0MWGpry8RGkVLQGZ+neM0tqKwIfgcrBqAGq85c4izoYQTe8FVuZ0
 CkP7ARx0sfUQSQGEyjOCikrbi8a1/MSBhf9bD1REZUksDkhsotW40dF7jb8qzL7fGw3H
 HAzcH40/kQOdLN70rqFCj1f2YNn+vZ8JBDtZhD+cVFt6M0GAqs7Cfvs9uhZBni2UaUHX
 p+MM6eYTh4LkhXlTZSw8ef6Ednz6ImcZQz3Rxc292fRT1FPlbrKKHZAc2ZdKc/WS9AXZ
 XxNg6Keg8mIFpk5JlRat79RPTnASmxY2/sx8965bDYIoQF49MxjaqnGA1KOZeoV7kxad
 rLsw==
X-Gm-Message-State: APuU4Z9ZYdvR5g3OO0f8MAjI4Ci0YNEPVb+WH1J3fMziPA+Xec7zUuv7
 8PdRuraZvb7GjKRwVwUkR8crzqp6BmPVLJdWzegy7DE0wxEfGz5h4IphS3HxopgP
X-Gm-Gg: AZFdTZckVUafaZzwtMrlnDR4g1sY+KZqRQ8CecETufGh5nfQfomGGRxV/FC7sFO8Pq3
 DjQOYlK18nqhrZI8UG13VVW8YfeQM68dI7FolLngjwCoL9Qq386YzANLg9zOr/wmPFQIxNL7lKN
 U57AMVeHbnhk5jcEdi8N3eKJdwRE+1BIm2IZaK+wsLhFpeqbryIttnssyVx9RIlvyZiZVQA9KtD
 6FyC100/GLkI1tirdIw78aaiC4SNVsbUta6BmBNpgIBE+FHSGF0ZE4NKX8ftEYE5cHGrXdZcGyj
 GdjTCJr11EPjiUItg4Z4mmh09KXQuEAumvriGeecNGJgD9/sHAC1lblMnSi1Wlv/uOwj/KaGHx/
 xpZvicrwy3EFjy3ylv6bTPpK60CmbuKe5I2OFNBc+BiN3+6oMTGztL76VttJwGKtG0krjjrLNHj
 WHy9Ndg/9WVAKWiHTUkuKfNQo9S4ejNX5i/tZ0lIRMl7pJdSMY6mZ8MSn9G1RjZBTM0AC/q9fbM
 kYa1TJwyUjtCjt825X0HafWXMNrdmuDRacTke4jN+wZ9X5QR6yaKKG8RXTiQrShXlqx27sGO8Wa
 1HFRLWFQfvtipPRdaUciqobF8HX2sMm9UaQ4LzAFcI/TKsohxxSOhl5Ns86Il5uX+5+UblVknaE
 Zu0kb7X668n6vfl10q+VANY6HMVheVTeZwfqwFb4327qPBwUUXghU0MziP9ZP1acDJMSjCzrkDn
 QY5Ch7WPR9CbKi11jz5Wx7td4nFZvIrcblKGJSMYd6I/S6wbSW/Kys3HCFiQWLylkb57Nq6d8dT
 lVqTKpbRoGb+tlqJkZ4sn7GrA==
X-Received: by 2002:a05:6830:2708:b0:862:c4ae:7fca with SMTP id
 46e09a7af769-86315a09772mr40047236a34.26.1796086468486; 
 Mon, 30 Nov 2026 16:54:28 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168bdc75sm27044360a34.8.2026.11.30.16.54.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:54:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:54:14 -0700
Message-ID: <20261201005425.1554017-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-fastapi: bump to version 0.165.0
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select the new direct runtime dependency on anyio.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-fastapi/Config.in           | 1 +
 package/python-fastapi/python-fastapi.hash | 4 ++--
 package/python-fastapi/python-fastapi.mk   | 4 ++--
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/package/python-fastapi/Config.in b/package/python-fastapi/Config.in
index dcb403e385..5440eaa9be 100644
--- a/package/python-fastapi/Config.in
+++ b/package/python-fastapi/Config.in
@@ -2,6 +2,7 @@ config BR2_PACKAGE_PYTHON_FASTAPI
 	bool "python-fastapi"
 	depends on BR2_PACKAGE_HOST_RUSTC_TARGET_ARCH_SUPPORTS # python-pydantic -> python-pydantic-core
 	select BR2_PACKAGE_PYTHON_ANNOTATED_DOC # runtime
+	select BR2_PACKAGE_PYTHON_ANYIO # runtime
 	select BR2_PACKAGE_PYTHON_OPENTELEMETRY_API # runtime
 	select BR2_PACKAGE_PYTHON_PYDANTIC # runtime
 	select BR2_PACKAGE_PYTHON_STARLETTE # runtime
diff --git a/package/python-fastapi/python-fastapi.hash b/package/python-fastapi/python-fastapi.hash
index 8422f7684c..d49eef2b1b 100644
--- a/package/python-fastapi/python-fastapi.hash
+++ b/package/python-fastapi/python-fastapi.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/fastapi/json
-md5  615d6ffdfaec36a6303202c48fa9f676  fastapi-0.162.0.tar.gz
-sha256  6a22c1e2e6e32e0633ee7e170f00009a29b8228b16feb219ee42f32fd8d88a8f  fastapi-0.162.0.tar.gz
+md5  35f4a15cb69f95ce9205cf93362f4a0d  fastapi-0.165.0.tar.gz
+sha256  dd94d4128319c1e1d50535ab023ab698f850a4d2822f0e181747b46f4ff3c0ab  fastapi-0.165.0.tar.gz
 # Locally computed sha256 checksums
 sha256  4ec89ffc81485b97fec584b2d4a961032eeffe834453894fd9c1274906cc744e  LICENSE
diff --git a/package/python-fastapi/python-fastapi.mk b/package/python-fastapi/python-fastapi.mk
index 9efb3b23b1..ea4eb78e0b 100644
--- a/package/python-fastapi/python-fastapi.mk
+++ b/package/python-fastapi/python-fastapi.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_FASTAPI_VERSION = 0.162.0
+PYTHON_FASTAPI_VERSION = 0.165.0
 PYTHON_FASTAPI_SOURCE = fastapi-$(PYTHON_FASTAPI_VERSION).tar.gz
-PYTHON_FASTAPI_SITE = https://files.pythonhosted.org/packages/e9/eb/2cf8c80abf09b2800aef0a83b41066fbfda8ee5495b7a08b9d1af40f7046
+PYTHON_FASTAPI_SITE = https://files.pythonhosted.org/packages/27/f9/e7820ef181026fea100bde02d811445bf8e883362d7092b6928767147056
 PYTHON_FASTAPI_SETUP_TYPE = pep517
 PYTHON_FASTAPI_LICENSE = MIT
 PYTHON_FASTAPI_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
