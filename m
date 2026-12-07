Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E400606A69A
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 11:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eEIXiyx4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C5D180E66;
	Mon,  7 Dec 2026 11:58:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fQMeyjscN_dq; Mon,  7 Dec 2026 11:58:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 27C3780E5E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796644720;
	b=kSi2rUz9rmevPusudo9VXB0za10/UtvDvsUViextWZ6Zu4KScjXFyiC/x+Zq1TNwqryS
	 u4y/Y9KDBKIezS1kBTkd/qTY74P+2bXqISsGwyDAfHhB2v7ZXrknEj5Q5jz4xZRwW933x
	 DpxGVnBd91Y20Izo4/RDdcLccWgZHFLmUAQU0b119Z/NU0ARneR81pa8qSV769Ta87kQM
	 fiTZqwJy+pRm3wQenfrghYcRqTzHegowMK6BfNwhKedDKsN+/tFN+Lpme3y4mNCi0HG0c
	 6TUHVondBCTjSMvZzcVVQMR36NnEKicK7D0zijfGA0Gs0vpjCM2c/EA6097COclmloQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796644720;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=swxpVZ8+CSlF6QDlwmY0OwNRTw2zARJYZrcVTIwEGZY=;
	b=aIwTgPe2aE7rWX/4rvi3sBmm/KOnIaLed2lyZovAamc+POHQHtUzTh6EqwImCArM8zaq
	 Mg6Uf6Viy9KmW6Npi5yt5Z6VvxTKZxb3KhfeRUJgKVmjAm8k5Dn5+3N9HXR1r4oU0AnE8
	 j4DTrZsWsKlL7t5jWZFPehDGYX1dx/y3VC3zHQg3uSHA/X6D+JeJNhS1wiQ6Agh9l0+2G
	 3F+dIwvWkxxQNuy5vmvuTQgp4ln0hPDZrVZr2uQm0Qpw2uoxdmaL0FQmbwm3nAWnTBe25
	 pJ7y0tVOOoWlomTuYap4WN42xybvFrziWWvuwkM8qu5UwOECbyhgzNwUXN2VLXdzzpA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796644720;
	bh=swxpVZ8+CSlF6QDlwmY0OwNRTw2zARJYZrcVTIwEGZY=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=eEIXiyx4PjMlDJnuLmWmNkT2T3wRryRrVXLAkRk70SREzLap3oaTtWq56gEzl6ezL
	 CrZFInNwXkzaoOjJDmgse94xgy5SWzVurbVFTzuBJIrc6rnQtoaPZKZbK9pYEe2s4M
	 cIV+IDCvzpBrhi9q931gC94EadXsMNJkZ4wyawZpZqQHlXHlRzxpJOS5CJecZMgJ8B
	 mVRk2Y86ET+fO4Qccrygx7U9cmgpX7CMwPrhTsWUnMbBjBzlYZ0ca0/R06pBooVnWx
	 5IbSJd6eyBmu/0o9eUOH9sejoobPX5b9mcOCZ+pcP6UnZs5xnPkWlpxletYRl+/vqN
	 kamj5CiaveepA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27C3780E5E;
	Mon,  7 Dec 2026 11:58:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 93CA02A8
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 11:58:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 75E6080E5E
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 11:58:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zr81-NEczrbV for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 11:58:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2837B80E55
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2837B80E55
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 11:58:36 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 2E5A02C852B8;
 Mon, 07 Dec 2026 12:58:34 +0100 (CET)
To: buildroot@buildroot.org
Date: Mon,  7 Dec 2026 12:58:15 +0100
Message-ID: <20261207115817.455168-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-django: security bump to version
 6.1.4
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: Manuel Diener <manuel.diener@oss.othermo.de>,
 Thomas Perale <thomas.perale@mind.be>,
 James Hilliard <james.hilliard1@gmail.com>,
 Oli Vogt <oli.vogt.pub01@gmail.com>, Marcus Hoffmann <bubu@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following security issues:
- CVE-2026-124827: server-side file-write via RasterField assignment.
- CVE-2026-132092: potential SQL injection in range and in lookups.
- CVE-2026-115868: potential cross-site scripting in the
  truncatechars_html filter.
- CVE-2026-125673: cache poisoning via dot segments in request paths.
- CVE-2026-119642: information leakage in admin changelist via "pk"
  alias for OneToOneField.
- CVE-2026-127929: information leakage in admin changelist via reverse
  relations.
- CVE-2026-132809: heap buffer overflow in OGRGeometry.wkb.

Full release notes:
https://docs.djangoproject.com/en/6.1/releases/6.1.4/

Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 package/python-django/python-django.hash | 4 ++--
 package/python-django/python-django.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-django/python-django.hash b/package/python-django/python-django.hash
index 4f51294adf..4845c4e099 100644
--- a/package/python-django/python-django.hash
+++ b/package/python-django/python-django.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/django/json
-md5  3cb5521afc0cd034743c7c258d3cb85f  django-6.1.3.tar.gz
-sha256  b5d2d9e35295065d13b1927b3f19a59bd119f737aa6299def14ccca1ae3c8c0d  django-6.1.3.tar.gz
+md5  a0afbd93f8d46eca00f854450914deca  django-6.1.4.tar.gz
+sha256  15426d60693e8d1cdeb73cbbb776a2222a6953cf9e16de32e303bd9581e3cbef  django-6.1.4.tar.gz
 # Locally computed sha256 checksums
 sha256  b846415d1b514e9c1dff14a22deb906d794bc546ca6129f950a18cd091e2a669  LICENSE
 sha256  be30dc0e3f7010af6c453d205feaece1f89494789b6e92f0c255ef597a1e6864  django/contrib/gis/measure.py
diff --git a/package/python-django/python-django.mk b/package/python-django/python-django.mk
index b3c4ae54ec..19fe157409 100644
--- a/package/python-django/python-django.mk
+++ b/package/python-django/python-django.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_DJANGO_VERSION = 6.1.3
+PYTHON_DJANGO_VERSION = 6.1.4
 PYTHON_DJANGO_SOURCE = django-$(PYTHON_DJANGO_VERSION).tar.gz
-PYTHON_DJANGO_SITE = https://files.pythonhosted.org/packages/55/79/49a609ea76ec51404b482932e33f1e6858946b920232c11b11a25bea3032
+PYTHON_DJANGO_SITE = https://files.pythonhosted.org/packages/24/ee/343918ea09635e6971a2ade48e3d5faf44a2fc26d5b2afc83aa818b66ecd
 PYTHON_DJANGO_LICENSE = BSD-3-Clause, MIT (jquery, utils/archive.py), BSD-2-Clause (inlines.js), CC-BY-4.0 (admin svg files)
 PYTHON_DJANGO_LICENSE_FILES = LICENSE \
 	django/contrib/gis/measure.py \
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
