Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83078606A329
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Gyyt+nQB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKN7i5Uk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5EE188203C;
	Thu, 10 Dec 2026 22:39:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1x8nEkUYUh-4; Thu, 10 Dec 2026 22:39:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8C4F88053A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942373;
	b=Hr28E6/tzDHw3wBOk2VVDu1L0ahBSusURRdeEHfZ9rHoj4HDnHcTHjBWJ9Kk1W5EETJc
	 /uIgtIrnW43edSak3bkSw5ltDEZeub0LfsmKOn75iBMcL/pnH/bGsOSXg5jjuBSL5xVSA
	 Iz1Fv4Ak36XemkuyYuH0j9EqB25N9tTrp8l4+wcVp224UWpudyt5Fm9rBLh6NsuYt619v
	 X+OkLdUCS8RVbNGB3q/yX8HoNxcvkjTGAc5aDbQ+j0I/++JRG/e+LW3/JkxkkkkNnNYMv
	 8gQgKtAnPQEnze6plvqNLB6CQFMoE7zd9bF49IucxD9bt6jo0hemU01B6cURhCTr+FQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942373;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=etWT0UMFAxzDVTOIbSbJoMbfJE74fOQEnkpl4e52NLA=;
	b=Sq7gKGIA/Bh559GKJc/LIplKus6cTfpOD8I/NNorUnyYsCi5iEEbWrdlVR2RBqTlTiNC
	 YhMVMN0+DRgv/yKoBAQUkbKPLa/Q98gphEciYkzyFaUYmGP93R2rsySBRpMPWQAMglIUq
	 CYxAWjcWGgZvLFSabm/DFG0VMBOpMYT0NUMVXIwNVbh/tLnGQNLtYAwPrC9Z+fH4xVA2T
	 I6zEzXY4OjLu1F2vsEflX++NTBfMx3CB9YSlI+CN7Y5Um11AWKMvHsh+CDZIi5xj+sbLh
	 TBENS281UK79cXIyYVWpV7uPvBNFzpocm6j4Ax0NVYKQ+x1ahLMU7f+cJtmfulVLrng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKN7i5Uk;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942373;
	bh=etWT0UMFAxzDVTOIbSbJoMbfJE74fOQEnkpl4e52NLA=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Gyyt+nQBvlwHwJpCnajZZbgk0/7TyhZutYNKQQjPNb4cl31NgF8erIjVgDUP/Yk/T
	 NvABDBZF04R+qiORi70AHIGER8RqEFJ6GB+1JI2PKEhbJJntO0kD0YUEgr/8yepzVg
	 rjpRHGtXTs0CxQKSxyvVkH2b6C7k2nQl+6DJWmVIWRdd1hRAcFzIvujC2qmyX8l5/5
	 RKDY5O/zRA8cySknchwKw3Vs3WdGwg5gH1j6RNDCcQ4TXBxugzrBjfOULEtMu106ZM
	 PKR3yjPYjbP0/yihxdXkXs3RELl2D5+UfW7iNN/BlCdWdP5UGOpdeO+IZg37xLR7K1
	 NK4C8qDGQ6F+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8C4F88053A;
	Thu, 10 Dec 2026 22:39:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 361A7D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1BB7182077
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UN61S9SiXMZb for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D8F6A81FD6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZKN7i5Uk
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D8F6A81FD6
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:24 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-8631e07b756so213104a34.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942364; x=1797547164; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kZXHYDtKi1f0WoMSzUIYvrpduZ8hZDIvcPvU87lUjhg=;
 b=ZKN7i5Uk7ZOm1i8tqsNcuN5Mj3DgV66t0iApJZ6sbSbdD+lF3A+ARYOt2MNTp/1WN3
 HXSLdXGdO25xNVPksZ7UDbELLLCvNbDN/B933f0mLQbRs0q+CB+vz9fx6dMtZL9PSJqg
 +TU3G0squ9jjbrJX6sZEWJSZ/Rf5sN7oJ4IhwWJmOK7thAQrs3IdYTpfie60bHstctrJ
 M20+O1aS5UgcUC0FvJqS3nzfN1iM/dH26mm/0mMisLGVjUVOahXnZGxxR1riXCw09lAU
 HfoqulHuvFLS9upcF/qfiUGyuYn7BnHpq/lG7KcIzGFZhxui/HEbusC9rWzpWf6aCrfZ
 oMYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942364; x=1797547164;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kZXHYDtKi1f0WoMSzUIYvrpduZ8hZDIvcPvU87lUjhg=;
 b=XBu0ETI/h6xuNMJ1rh9+kzsvRmmQwS5bvnIvBmzgjkT09bL6mfWB54mZJ/+7i7BEp9
 9bOZ+QZwH2X9QJxuf1cnIlSSzcQycgSKaMtAzFx5uoC81xrVFay5rsVoo+jKz9ndQzDt
 lsF/k1BxiNCqweKPzZT5oLYdDdgOtKYm3R0GeVxOaJZpwwFz+9/eSDpNWnPnyve21hh/
 hUFj8+Jf0ee4R1YI4qF3cmP1vCl9CFN/cbTTfi0oeIxn9Wsxsh7qiIx++cTge/KS6X20
 0dupHXJtgrGZ07QvZTEsLXwz1BfYM6fI9/FSRlxgc/h0IryQpIODhwzbmn9Vue5nP4Hf
 7qFw==
X-Gm-Message-State: APuU4Z/3oPIW32Wkg7QWUcX6cvqezVgQIYb86mlzwqT3/A41iBT5cfGm
 I2TF46A8Fue9HoyZvVUXj2wYBiDBWRIrz6P7EBgfGICzqoZdJBTe/515CbwwW7dU6oU=
X-Gm-Gg: AZFdTZcweyiGxex3naBnJLe2gC/I2LIzfKuxGtXx7lgJNRvZ7p3dh69oLEKYL+cbQSB
 XjJQx7wE0StNdZv2OurLcvSRRmszCN9Q//DfZvHEhgg3lgSdTpRZXIUAkpmrPDx4CGtkKcj2bC8
 X4FwdCOuGg33yUJa9/EaTatVfS4tPRyoce9oOvKV4FgCajGJysUbvxyturK3gurLhAoshrsBi4G
 EFcI3kX2IOFawAt8M+i7JeOOwOnDUQNomkEXgNwh2HreOm7MjzMfSqrzPYz8830Z8zFcKyPXSKm
 weuYE82iXFZ6ZwMm9rjb6eG03a22ef/meGDFILJ1I20U7PRHzgtVywrMtCyFlUYL8G34XFIQ/zu
 KQqz4KCg6ZpMJPa69I5siAxEzkMVxRUMo6e42GAjbOLcGpaefkxP58P79mcsAvPKZtzKAr20Onk
 fGL5xGbDxd0qf95c2SWP4Bf8uUS6Hp7BYU3at9jfREfCxWHwV03Qp7y0TYOh5GzjrfeqnYwkd1f
 WKsxWTn2I0wWQmmb6P7QypUn9daWclxKxhiq8ntoWDepnPxFkI/8nbWKYV6Lhq8+GKNvLO5pGbJ
 okP8Q/1QfG6ZcBaLV+nrJFiHpS9n+OSD/Wh3TeSBXJRaz70FtXTkgQaAoZInSVKKWJlo9u+kNvP
 iwOuG2i+CC3Jtvx4qg4T7sYupyNFrE917EWCsxrXcVLG8P+qy/t3rNvaBUR8kvMe3pvx3scvbqj
 /ehKYMBu2pehBcHiMvzcBcJxffQ3pZCw53HHx59HP1XuzwkwdnDFCDUs7DvDrJ+yo5CgDLRFiRa
 Nm81imu7GMWd2ESEzyZKQ6q
X-Received: by 2002:a05:6830:25d1:b0:862:5c87:308d with SMTP id
 46e09a7af769-8645bfb6c9fmr1174220a34.25.1796942363691; 
 Thu, 10 Dec 2026 14:39:23 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:42 -0700
Message-ID: <20261210223840.3536640-28-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-regex: bump to version 2026.12.10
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
 package/python-regex/python-regex.hash | 4 ++--
 package/python-regex/python-regex.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-regex/python-regex.hash b/package/python-regex/python-regex.hash
index 0a3fe41bed..f457c4781f 100644
--- a/package/python-regex/python-regex.hash
+++ b/package/python-regex/python-regex.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/regex/json
-md5  0b1ffd7b847068bbd61b0b67ae34c360  regex-2026.11.30.tar.gz
-sha256  6f40525f29f780b384f85511d83c4be4ae3832ed1a5eb786cc13cf3d62a7fef4  regex-2026.11.30.tar.gz
+md5  affe2041717269bd24c0c04babb58369  regex-2026.12.10.tar.gz
+sha256  85c33bab61df950b78b0084d72bd1ef636da68aaab453bd7a9852d3cbdb98c0f  regex-2026.12.10.tar.gz
 # Locally computed sha256 checksums
 sha256  bff55ef4cdcc8c14ce259f8e8ab60e264418440d6335f4dc138273fbd506144d  LICENSE.txt
diff --git a/package/python-regex/python-regex.mk b/package/python-regex/python-regex.mk
index a480040074..60dacec516 100644
--- a/package/python-regex/python-regex.mk
+++ b/package/python-regex/python-regex.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_REGEX_VERSION = 2026.11.30
+PYTHON_REGEX_VERSION = 2026.12.10
 PYTHON_REGEX_SOURCE = regex-$(PYTHON_REGEX_VERSION).tar.gz
-PYTHON_REGEX_SITE = https://files.pythonhosted.org/packages/a2/60/19b5ec2ec57aeebbbe885ef4ee4722e135397b682380ecaf5e17fcbad068
+PYTHON_REGEX_SITE = https://files.pythonhosted.org/packages/d0/26/2cd27250d7c1734919a02a3a4db7212e4ea3615ccf24109d9f5bc4258692
 PYTHON_REGEX_SETUP_TYPE = setuptools
 PYTHON_REGEX_LICENSE = Apache-2.0
 PYTHON_REGEX_LICENSE_FILES = LICENSE.txt
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
