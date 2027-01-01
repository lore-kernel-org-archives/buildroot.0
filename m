Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B31606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 17:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZpKxtUAG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFtXhMSW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F283980C1C;
	Fri,  1 Jan 2027 17:59:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rrUa8UoGCZuO; Fri,  1 Jan 2027 17:59:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 11FA880C27
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826341;
	b=awlkslwjxxtNN0PsrTL7J9PpC/NHKLOp4fKnj7DcluCYBxRfP+xhmqh9qkpVVkMH3j7L
	 VSAmkMlABC7ISMV9sP4CX7JS5WKARCQkuKK3ccLwBXXbGikakZvLJcOiW8hN3cIFRKY36
	 Kwdm0Iic0QoIUvheAOqg26Z4UR2oODQslHfJ7wGFu34KJ3u5tTdLJFkQTFytqMGtyCjhb
	 TYm6fOQe8vezRcLbszpm2ikt85hg0JqMs0n4CkMwLak1hlXp2ophgRqSdA/e7AAAYxtPq
	 SRB6fC4uporVhVSdMQ7mEKvTl0UhikpJ1t2bqzlSbsm2Y838DG4flF1FyrZrQ5UW5ow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826341;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=C4phVxxovsc0tg0039wILi3y527PvYGGDYsvog1Slfo=;
	b=HyhWAkZbYNQI680MJ5P9hVdtb8o95kBq10xBhLIkNFVbsM4+gYsuAFfQaCqjoFfVpixR
	 zPg4/gNJXATmeTqc0H3p0yjn7KQSLfWql63N6GHAULfCzaCIERIE1sm/5Hj4DzFNqtz69
	 N2Exwrj7pP4WYEn4P0NCoVMc0DZU47Y9boqAAtRSn0bVLWnXyRcKCvzaf9xe0yUufgMJe
	 TjUahoDjYZqO/6OncE09y/06uHl6cR4a0bHU+xDW5F6o1kmx91NN3s4E+pM27n95R1NCw
	 J7juEqUdxgfe6fYuhyzaCbU5jfAWYIksVT5PiKC95pQrGB9GNME6d4W3STvy02bG8Dg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826341;
	bh=C4phVxxovsc0tg0039wILi3y527PvYGGDYsvog1Slfo=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ZpKxtUAGe1hRXSFnIRRqflHkMB0Od1lSAld6JP494OjDaHulbZpZBDHeAU2XRpH2L
	 oB9P4OPMh/s/vSuQykFe7+9oz4cHn85CClvPkRIJKb77xIGaK/s21VJPfM3Wh2l9yp
	 UztXDJrD7Dl/0r+75j7i2slNxW+dhkpcOCY7HtXTXHzwNGGqW/B8YoogRDKiGl3xHD
	 5YVCusfZvmVQvIYZxRwwLIJwi0WKFNVPXoaCql/NcgAKNyo6FLFK4DZ6DpdV+bTEwf
	 YWFHia/Zsvtof+jlQM0fDRabYizP3aPyJPnrh4kkrgg7gOmq2KyzzoWLscIlslk5i/
	 EtIfYFZCsu1sg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 11FA880C27;
	Fri,  1 Jan 2027 17:59:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D12DD7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:58:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7F2A0606A7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:58:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GIJAa1EVC2vM for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 17:58:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1D30F60668
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=XFtXhMSW
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1D30F60668
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:58:56 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4f13c94e364so3976297f8f.0
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 09:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798826335; x=1799431135; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GZZ4U7Mn0jCwMJ+eJBVUQKritN4oWZ5bW+RUjiJ5mag=;
 b=XFtXhMSW8QWZQucnlot627xx8STYkvGJAQ20AoNeECFVAJhffUPc6C18JHNGg9ZkhN
 OnxvVU6vJ7HDAOzffiA+QzDg0ItGot6uWpesv9S4xSpyHtM0EpulbhXK3pis/43qtCcA
 UWa8HD7LXn0k0ObydH2v2R9F1arrCaNLUiBaouptJ2bKn1eIt3ajWxLRUBc0nePLsegD
 TnwXsrgP4oXfv1USNhE387WAoJJrx2MT0JoV48ZIRUGCRW7dUNbQsV+QNNSsKjJ9y/8s
 w+5vtHpEpslmiZ8/Xlo9Hu8BmY68ta8bfG0or+h/UfdjrG5kIc9IgdnL2TsUd+w+YNaR
 SJTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826335; x=1799431135;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GZZ4U7Mn0jCwMJ+eJBVUQKritN4oWZ5bW+RUjiJ5mag=;
 b=vw0T/eXfRglC+yp5TPhhc6bn1U5wRx9XKLSpPS0TFMIt6pJvfAoKi8OrnmwGHtvi+O
 IimVH4jXi6HGmjAhiJe47mK+lZtFDxFNbo8qC82Rxwh5mtLdVrwW0/Dj7vzucyeZ4v1y
 +e3b/3f4TBLuZ0hNJJkDKIPbraWO639Oya3doOhlK6uy1djJ9c1xeIyiezRBPRQWgDbL
 /UPx1YqbOYW6B+WzEfTzXW9uQ3Mxav+QY6Dv7ne3WfdiP6ZvfUnZtdeYHJesrHwZp0rf
 DtJxWsYEWUlcua3SB0QfqejmFSjFNuxftKj0zmHLMSmU7IAZ4yEk891FKM0VwLX+Tlzu
 pFBg==
X-Gm-Message-State: AB4q+uHpYDPs6MDwqC7VtxyBD65aLnnsT452Ju9BWrTvI9+whGGNVHQJ
 qe+AZl8it6//F0Oi65V5cGpqk6BukeSXnhPo5n9yQ07N/nu3z51+rR3bobt/0A==
X-Gm-Gg: AZFdTZfa8VJs8rkCJy8VDNNdN4+2vzhYlHXIgzGwTwhCLG/g0a5ScnJ6cCKT5cMP8t5
 Y4S59bjihq6uWGg1lbkKAKWDO/prZKQyVwebP+pbjkX8XvnAPmw/i1QtzSddKjehSbTr/UZth8R
 1EhEWj5Gdgb0AzHTn88/Zw0pdotM0CbocSjLAeZN7NTTYLWxkS5IGdGUw3LU129aeyJUxuX9cIP
 yYG3WFHZ04d3HXEdR0YPrk/FGf7h14KrG2hm4q14QmrOR6UtMstCeU3qfFGLAkyKdBkf51yMfLs
 dOPFkkuSKsd15rJRbxrSZjhd4pmRdT/UdvA1tS3Up7ZGZbYguPuVdMIGataDMbgMH81ib5hakLT
 YBSL/Jct0x6SwSUd/vBaO12DxrG9Q9lQHk7ubdst+KSdOnLGsesXEjGAJVgJ1BuwYsFvbIUxzik
 6t5Aa5em9Qfb9R/60CXT0qlCliIjCrTyUItks0vzK9MPwnBfhy90fwrcO0ID4YJVndjcQrGizG8
 ntlGbm/0nqLQhSZ1scXAGIL72zYeH6JuqLKbu6iYvCFlx3ZqHWsa7f1S/PJ7Gm2itrkCOEqqzu9
 vO48hBk80LK2CJqu8++xMv/2zHiPjK4JjnWUOY3MDk8idT1V9h3Q+04MWTVegVwXXVbglWwj
X-Received: by 2002:a05:6000:2204:b0:4f1:4b2b:660a with SMTP id
 ffacd0b85a97d-4f14b2b6b39mr51790684f8f.17.1798826334857; 
 Fri, 01 Jan 2027 09:58:54 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ea99db3sm60557272f8f.45.2027.01.01.09.58.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 09:58:53 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 18:58:44 +0100
Message-ID: <20270101175848.3860286-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101175848.3860286-1-angelo.compagnucci@gmail.com>
References: <20261119095629.1990220-1-angelo.compagnucci@gmail.com>
 <20270101175848.3860286-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 3/6] package/python-pydal: security bump to
 version 20270101.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>, Julien Olivain <ju.o@free.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pyDAL does not publish release notes. This version fixes two security
issues, which have no advisory ID:

- SQL injection in belongs(): a plain string went into the query as SQL
- with several threads, a query could use the values of a query of
  another thread

belongs() now refuses a plain string. Code that passes its own SQL to
belongs() must wrap it in pydal.RawSQL().

This version also reworks the internals: pydal.adapters,
pydal.dialects, pydal.parsers and pydal.representers are replaced by
pydal.backends, pydal.compilers and pydal.backend_base. Code that
imports the old modules breaks.

python-web2py 3.1.1 is not affected: it uses its own copy of pydal,
from its git submodule.

The pydal runtime test now takes about 8 seconds on the emulated ARM926
to import pydal and run its sample, more than the default timeout of 5
seconds: set its timeout to 30 seconds.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v3 -> v4:
  - bump to 20270101.2 instead of 20261107.0: it fixes two security
    issues

Changes v2 -> v3:
  - new patch: python-web2py 3.4.1 needs it

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261119095629.1990220-3-angelo.compagnucci@gmail.com/

 package/python-pydal/python-pydal.hash             | 4 ++--
 package/python-pydal/python-pydal.mk               | 4 ++--
 support/testing/tests/package/test_python_pydal.py | 1 +
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/package/python-pydal/python-pydal.hash b/package/python-pydal/python-pydal.hash
index 22d0114dec..fdd7994240 100644
--- a/package/python-pydal/python-pydal.hash
+++ b/package/python-pydal/python-pydal.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/pydal/json
-md5  21ca33debbc8a022137143d4b04dbaa4  pydal-20260520.0.tar.gz
-sha256  a1a01d28655231b7e0893ca13e9c92084549f7761042e1ae9ef70d37146737c4  pydal-20260520.0.tar.gz
+md5  5519d15067f54bbd01929570f97ffc69  pydal-20270101.2.tar.gz
+sha256  90e16ff64920b9bdf6552d814cdbe3f5cfd01b5acedc868e90d5b0a7cbf987f0  pydal-20270101.2.tar.gz
 # Locally computed sha256 checksums
 sha256  1f711e93f1e0c2eec576e2e60597dc2ed6f0a661e4749c6b8a39f0d4a72be468  LICENSE.txt
diff --git a/package/python-pydal/python-pydal.mk b/package/python-pydal/python-pydal.mk
index 45ccb2e888..63994e404c 100644
--- a/package/python-pydal/python-pydal.mk
+++ b/package/python-pydal/python-pydal.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PYDAL_VERSION = 20260520.0
+PYTHON_PYDAL_VERSION = 20270101.2
 PYTHON_PYDAL_SOURCE = pydal-$(PYTHON_PYDAL_VERSION).tar.gz
-PYTHON_PYDAL_SITE = https://files.pythonhosted.org/packages/20/4e/1d576fcb6857f56cd0aeb413c387044fd609140628d1c401b7ae29ee6190
+PYTHON_PYDAL_SITE = https://files.pythonhosted.org/packages/cd/0b/cb55300d4e7a02797eab5f8ece8968f5a95f3610f2086d71469fad8b9225
 PYTHON_PYDAL_LICENSE = BSD-3-Clause
 PYTHON_PYDAL_LICENSE_FILES = LICENSE.txt
 PYTHON_PYDAL_SETUP_TYPE = setuptools
diff --git a/support/testing/tests/package/test_python_pydal.py b/support/testing/tests/package/test_python_pydal.py
index b0166c7a8a..6a6573eb88 100644
--- a/support/testing/tests/package/test_python_pydal.py
+++ b/support/testing/tests/package/test_python_pydal.py
@@ -10,3 +10,4 @@ class TestPythonPy3PyDAL(TestPythonPackageBase):
         BR2_PACKAGE_PYTHON_PYDAL=y
         """
     sample_scripts = ["tests/package/sample_python_pydal.py"]
+    timeout = 30
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
