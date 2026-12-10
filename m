Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24154606A32D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VtfzcEYf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=THwBE7wz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E72E182048;
	Thu, 10 Dec 2026 22:39:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VGe9bIrUaYpZ; Thu, 10 Dec 2026 22:39:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ED2A68201C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942363;
	b=My7xCTPUOe0JqTW/sakOUtmD/CuNyeQx7Q+4ID1GKme8R5eAA6MhLFDBcrNtICd4Y0Ew
	 a7QJLi7VGWHbS29MIZRT+h6gttJJw54xVC0HAnL9PHYzVmpz8HadVj3evy3Jhnh0AhHlt
	 aDczRmkxmdpb9C9lp/KyOrJm/u+ZVv12tvZQIgyFJbcYjY7nmP60e2QUpzdsEVbj0gc5Z
	 PmdEk2JJWPbuFH2MB8dZDazrYIda3Wz8jzEP68KtT4uf4IJGGvNOblUXL7Im6foIby+R1
	 NEImScd6d+KKl+O/br3viKjbdhQpR+/HWGzzVYo+3urSpDhmAbs8cHLjK4Cf21Q3baQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942363;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=J/WhrwBn2urDigWvz4cUjt8PvpHxug9bBKtQf/Jz+LM=;
	b=qa5F0YH/8n2mkoizfFhllDOH+IPtdN1ZUValngvJoeK9Mp+OwFlH+nIMShAD/6rNFq2s
	 FJfUo798fRB2d964Hx1lDCdBZep2XBHXOx0eOkg66xD+3FE4sySrVmNgspCdXKHOb3hyv
	 nArVoNE/czNJxGEdiM187gzxgFsDvInmvNYHXSwVWBAcbAorPgWi3SP6VJdVDKrMXHWaQ
	 GnKhKHqeeV62VzMtKoSLNzB8D2K5VyvGO8rKdXIrdR63YQ4p/H9G3HW4LsifiiHLaiHRS
	 1cfZron6x21alNP9q+vqaRifmGg3uXerKTAabgEyzA9TTqSQwOeeBEBqRyvXpB8DkCQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942363;
	bh=J/WhrwBn2urDigWvz4cUjt8PvpHxug9bBKtQf/Jz+LM=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=VtfzcEYfRqv2nVRO2DEouia9xzS5Qv3iTPvmlZFVf5Wgm0LKgRA/ciDeNfqoOhkT8
	 Ks3xMm5Y8S6unzFZ2eAARxQ2u8T5CGrhw4QB1HhjbHfUyHz6+nWhrbKsg2JrLJkWGN
	 mAp7XTS+sW9fL727LILyZXwEtzpKz6hMbJaqOYnA/K7BMcL+8x7YbNknSSmXGzkeKL
	 8EKvmhZCVLsA0Wd6i282804+NmS2cECPa9aRwveEXFJIetc+g4FVa0cR2nMocfDB+L
	 gHsRzc+A8+Sh/tjxOllGg8Dnr5Cb5zM2JNPLLj0+KKXrVjUCyTACGCGjJ36barotof
	 fkO+BPp/19zHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ED2A68201C;
	Thu, 10 Dec 2026 22:39:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D6F25D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C90B140D8C
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hHOzaAZS4mS6 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B515D40DC2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=THwBE7wz
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B515D40DC2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:16 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-8629fc8ad64so210924a34.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942355; x=1797547155; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=z7rVlwmpwLD3xs7KSo3eWCHBNDNmfIrnxvfPwTJmLQA=;
 b=THwBE7wz6YrMSjFGLhYgbfYKI+T6crERJBJ/fN4s4DpfCYJrzhDWPEkm3YqcO4Wma+
 6t58RJQWwUs76vkqpsf3BSPzvakrAAyBRYtxEYABdd2WA+Gyv/A4jI7OOcJ1FPSfq70W
 hcgfcl5f1y1L7zyZyJHCbRuWDbpg1OzVXGGsHrhw3sV9/nKjHuXYQt+sZosgI7bexZPj
 S+aZv1truFz++/HOZzAVtn+MEaf0GC4pVrf+853xIv1fGJGHtYGYuxwWO8mmxfNFWjkE
 dIy5+ImP6rzO7aurC5Wmn8RSXSmBXXBI/V8n7SLiBiMTHI0mXHUbHF7He1IRXcBL3agV
 Kxgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942355; x=1797547155;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z7rVlwmpwLD3xs7KSo3eWCHBNDNmfIrnxvfPwTJmLQA=;
 b=Ae0RWdO6oPgEBbXxVC/cPb4z2sG9wr/JhEcUD0+nlWwmtaCLFAs79KQ4POPIZUvjQO
 sgJBGdBGqUDNLhctNrPx3UrQrxhy6/4qP+VEHSeV2pmB+KltXbx/nRZafLQTsFxjNWrP
 5p+jXAl1A0WxQ3PKEu1rKb0jQq8WNQ7cqO8silDfFM+vI2rUlLt4XlvOKlWlimpzUUfa
 85VfS7KGVTxLZZ3ymSwN13spUimMuMhJsQdKixN8QSh8VN8jbeC7dmaWilnKuKIAA9tr
 s3mx9pFKfwdYYvuC0vWKziKhRKxK6bz8uGKRU3xvxaMIrrg45pgIQahdAGfqA4ItjHN+
 IjHw==
X-Gm-Message-State: APuU4Z/DefkzveQU46OFCk+7oWKMfb1XuwuMZArVLza5TLMjAHXBMuN9
 arKZbEbM3n+LWEZh2cdhERGZvThxnniSygDGNNwb3t2pcHJcUuX8VdNVlpBfhAp5xmE=
X-Gm-Gg: AZFdTZdoiNFkeyJBGpKoGuYKnZ5fDSmlE/6RgZk0Ij/1HiUC/yePfr915mtChSdEWf+
 JGE/Ss1HB0HRqv53nUoGkxQp/mGxx5jJENuhlkX6vcVU+KvfBe7ZfDrsUeNQh139rWuL7eWfTZa
 kfEVp1P+h62ByXaz0hiAVhPu3l0NRJykL/B5KxT0v8qBw2wiyRsh/uPI6QD/3VvNFVph0RDcRn1
 q5j1PQ2gaBf3mGv3ebhzFjNlpvIJb9d88bqGIMuxC86ziIM6nh5kVd/m8iSR4x7qeEymg5TrOsS
 ZtXbs+6mfQNwEnjofFnjunDLR7UwojgTHvJL9s0L5HAHXUX7quxL8Pe5TBEs28rLstrmmn8LJ+/
 n8HqExX5vmrmY7HfDLUBmTc7N9FeHZyCkboH2x3omuV3gg41sYaS5q/MDKL867eGy4FicAz+54Q
 zct1VB9XXFKvwg4lAvMNWwk+AsGbadkcONrUK/dD9KIYTmpxX/d3QzvaeHQWeTx4lq4JbCHdtT5
 Z3wrCFIWa8I1hbqoXbiNiu5mC4w+yH/SOoPrr7Qk47tfrwDzB6dxY52Sbe7C3DJoQbEh0VqGihL
 9KIEErzXEa/T2zl8dwE+qBk6WLPLjdwdARtNgI/gMOik3dVsEv1A4kwF/7Z4s3HX9SkEtsRrJsB
 pMx6lm6Dx82XD6EcioDslo7pOW9EvGLIaveI8PHi+Wv+sje+sPsiUK18S9Yl2DfBuVcrEw/VSXY
 +Hn2qgxDhRzfCsyoxo0q8C2xQuOvGl1408gP8tqlKq5O9R7EePMqGmfc+Cm89Zl1azmEk6NHr3G
 5P6Ab+wmM3arg7tYStRW/YZ
X-Received: by 2002:a05:6830:82f6:b0:864:4a26:34a with SMTP id
 46e09a7af769-8645bf8033dmr1300245a34.31.1796942354352; 
 Thu, 10 Dec 2026 14:39:14 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:36 -0700
Message-ID: <20261210223840.3536640-22-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-platformdirs: bump to version
 4.14.10
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-platformdirs/python-platformdirs.hash | 4 ++--
 package/python-platformdirs/python-platformdirs.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-platformdirs/python-platformdirs.hash b/package/python-platformdirs/python-platformdirs.hash
index 3e85597fe3..7f7715ceb4 100644
--- a/package/python-platformdirs/python-platformdirs.hash
+++ b/package/python-platformdirs/python-platformdirs.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/platformdirs/json
-md5  d029c9c59d51bb7696fbfae39da9e80d  platformdirs-4.14.9.tar.gz
-sha256  c6b188e03ffd4dfe1bf8c4bcb47cd94711af244a9852dbff60297bd753684d5d  platformdirs-4.14.9.tar.gz
+md5  4864a1d6f281b27cc09e0ccc8ed96a90  platformdirs-4.14.10.tar.gz
+sha256  4c3da89ceb5c706064290a7c1e38bda618f8efeeecb10b738312a35ed6d9e2f0  platformdirs-4.14.10.tar.gz
 # Locally computed sha256 checksums
 sha256  29e0fd62e929850e86eb28c3fdccf0cefdf4fa94879011cffb3d0d4bed6d4db6  LICENSE
diff --git a/package/python-platformdirs/python-platformdirs.mk b/package/python-platformdirs/python-platformdirs.mk
index 2fc7e667c1..37d0cc5a39 100644
--- a/package/python-platformdirs/python-platformdirs.mk
+++ b/package/python-platformdirs/python-platformdirs.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PLATFORMDIRS_VERSION = 4.14.9
+PYTHON_PLATFORMDIRS_VERSION = 4.14.10
 PYTHON_PLATFORMDIRS_SOURCE = platformdirs-$(PYTHON_PLATFORMDIRS_VERSION).tar.gz
-PYTHON_PLATFORMDIRS_SITE = https://files.pythonhosted.org/packages/d6/96/549558270586699a271a18b1111482dc3fc39baa0ef61d183e230d2c961d
+PYTHON_PLATFORMDIRS_SITE = https://files.pythonhosted.org/packages/d5/be/01f40680d6981259c43e296bcd52145da40fdeca1899878df8c744165430
 PYTHON_PLATFORMDIRS_SETUP_TYPE = hatch
 PYTHON_PLATFORMDIRS_LICENSE = MIT
 PYTHON_PLATFORMDIRS_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
