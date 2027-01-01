Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC52606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=b40a0F9g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEMdAIH8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 635BF80C17;
	Fri,  1 Jan 2027 18:06:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eztzQP7XM000; Fri,  1 Jan 2027 18:06:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7453180C2D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826781;
	b=CFJeuHJEeqz7h83d1IgOjctfkO0Os+jP95DuIkaOQDDavgPlANsznH8QZBkqiAnb71PF
	 qLGbJtLSpY62DKGLbEkuaM5A9GJ6TDEx1jSzyw98eUWKSSC8CZ1K5ydj6uW4AubnPCQRs
	 dT3UxEx0HQSLsB+7CigEa4g4kFXcAf3kxt3wWiTtxUi76hUDeauRXmz8FvAKWFCkGnY1Y
	 CQV2mkKoPwKBWoKyLL5/BKYPOXt49Lvi4P9Q0HcWeTLoPS7KiEljnZCTt4YswiUaEzlkd
	 CrjNBSRYqKo3M8cwSipLKJQhW70N5bPY9M3++VTu8Gn+0nsh6dpcNRb595/cTSaPHIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826781;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=r9ZfiOZ+wQJeK1J0Ukspn0DjAOmkKioofr/eRL0o9Fg=;
	b=ZFzLVIZVdWtWZ6U5XjPMrBeMKUzOoqwg0/aSZuKzN9pi4uZAtedifBrdesnvqwiD24Na
	 NpPTBnZeCXfIE6ZCkUHS4aQ80IhLFMIGBk/0d4K2pzLg0g1vhEQZDfBdjLwsvusIwyr2r
	 6Nz5ivd65qKdWQxXTM0Z7QSOyovu4fmgfH+dljx/q3S1r0jQrhoXtdgUd/ACt9XaoHuo9
	 Z8TI2z8SyRvYVgRERQxhR1/yvNvKdbvhLIkarxMDosIpgagQ3dWAKWY00XHigfWHHAQZf
	 7SWvPbVBgFZxdcItLBSePjyjujskO9fVcKqQXzGfzSQl4kRBQlwB+WQlXwTuFCcDYwQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826781;
	bh=r9ZfiOZ+wQJeK1J0Ukspn0DjAOmkKioofr/eRL0o9Fg=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=b40a0F9gdwgUKt94gDt6BfnxSV9kf6CcSYjcWYqP2yuMGWAE5cgcR2OSrurb6YeW1
	 YbxWi642JcG8IizCGTvkefFPJSGNcEbCZg67cILtiIb/fo/Ms5r7Dyh6Bj+stgEIgK
	 4Q0zaCfqGsIAikzqb50w0r8zX/Y7RxM+BH/ZtAQto5osuWjAET8R9cJq3aEbcv+0D5
	 eOlQR0WmwEPzf/MRqSueOPZmJwM+LXKaxKfMvpSiwBflOLC0ine0nyHZ0ZqDX6gFhS
	 17vrc/Q9iDEldUS7RH4c3+FE82krayRs0uoY3cLQDhm/R+PHlPY/ReDQXK6g7gsdz2
	 1YbelqMpI+obw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7453180C2D;
	Fri,  1 Jan 2027 18:06:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B3F7C106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9A25D402D0
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yDNiT9skE7It for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:06:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 62D5E402B5
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hEMdAIH8
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 62D5E402B5
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:14 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so76047335e9.1
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 10:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798826772; x=1799431572; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jecUzPvV3JGgeL8+mZCSDfle8GZeD8TdPJRzSyzLnd0=;
 b=hEMdAIH8K4MBGpZt5K5zVFZDy8vk46u9SJebGNr5NaROqMS4NRQD09yuvESvyguy3i
 /rqh9lvedcSWxiS/lmVOzeSyyNu6AIuE1wSTAOn+94xPk6QOaCwpLB5FjHY8YFMoraIU
 VtIolAoAGhTnIS/8k8sSHN7qSriB38VKecNXSJzq6ppYLK9wfJazPideY0YUFgVpwVBf
 ixq98pV7kdvZLnFNx/aMXqicwnDMqaFvzfbe24vJr3znz3Gr5OhsvH3b8oz1NE51g/eg
 VZLvzwiy79DKfPo3mIFikLwfBZz0B5QrTcQlPoq3rW6heTEEtqNohoYRBplo2mBULkGa
 IcvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826772; x=1799431572;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jecUzPvV3JGgeL8+mZCSDfle8GZeD8TdPJRzSyzLnd0=;
 b=TH6/Yw1oXZ+YoAf3E+lCShn/c+blo4V/aO4QRKdROeYKIGgyca0cCuoXDKJ9uXhmAm
 LUJPo9Yc7a+z3OyXj0omnBkBfN6PgQYGiRiNOhXkT5NW4j9tUcVRUUPhg1zEgxakqgF4
 /cI6wWcMzPWgqQMen5yy7leNtMtBSUoR9HbUHiHHODpUf+tFY1wBWM/Hha8AjyK84JN/
 Oh8MqHIchUP7PvC95iN9iWJaH9qxlgYs1mzfmuabAwtD9676zKXiCVVM7ayZAjb8jV1N
 murZt68wzblZ+J0Ia7ZspHLVG5bKv9mg2HD5xoWNVZOLcM3PZS6uEMtacwgeps+DvZ1C
 Wxvg==
X-Gm-Message-State: AB4q+uHVY9CMN+82NLqPR1tJWPnV+3Cj0d+bhyrMP2QDfFMCRxc/jmIG
 LYmA4BGU9PcY+/QORmcYCkrKbGjHYd/5USZb5qSM0JKpYFuhY4Qd8xcLH53YrQ==
X-Gm-Gg: AZFdTZeoo614J2wER0lf6sx91h8iVTJpyPWUPSkzsyuqG5pigDs8zpwqbagkwPrD+5Y
 aIA3q/T72mjrRhCPWBJ4kd/CnbI67TBEM2tRz2vf0Qz6+8isDOEjsQLWjiwR6lwiYht8qxs8Bbh
 pKU1IfL5U8pabV04ee+C0Bt5OaJZeTlFXg78jv9v7jbfkO6cPYt1UyDBmXOwCH+F6c/cO4JDmQs
 JRhtRlhagJAtDTOFmMZxmXCNAz1EgnC4awWEd7+YdqZ/GB3YZGWY0wybjz2CkFFYLrVbheuKWaY
 sTCww0oopVKLfkmXOUNfG8pWEPqccHIfS2fLD1P5Vt/ZxHW8FR0YANaIUdPUDFnMXLe9ihGcAVt
 WiFIFAf48h55QduN/dK28MH7qiA313umYg0oTvxmPAg0adcnslR8hJG1mK/qCOUw83Td+k+HiY5
 Vtr+zOFvpELu4vTNgRRJK9SW2c8DSYNstSwFEALeX6QyuCohVszhxiLXtWPugJ831941D6/J6hx
 l0jC0e0GtRAEqWVC1cuWVc/I75jHQTIzWBMZrjWTIhU1wDiQIu65rpIZ2AC+8UOeBG+Zwg8nVqr
 5LwY46WJsykJ3e3u7v9zb1Vpqr09Xs/Rx/6JK4XlGuBW+70/4ZlqVnLkCP9Z5vWqNeN0+FmH
X-Received: by 2002:a05:600c:4e55:b0:4bf:47ed:6fd2 with SMTP id
 5b1f17b1804b1-4bf47ed7361mr84188115e9.14.1798826772194; 
 Fri, 01 Jan 2027 10:06:12 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f227c175f1sm815962f8f.7.2027.01.01.10.06.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 10:06:11 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 19:06:00 +0100
Message-ID: <20270101180604.3981957-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
References: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 4/8] package/python-threadsafevariable: new
 package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Vincent Cruz <mooz@blockos.org>, James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ThreadSafeVariable gives a value to a variable that is local to each
thread, so that the variable is safe to use in a multi-threaded web
application.

The sdist and the git repository have no license file. The PyPI
classifier only says BSD, so the license is BSD with no license file.

py4web, added later in this series, needs it.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/python-rocket3: new package, only for the context of
    DEVELOPERS
    https://patchwork.buildroot.org/project/buildroot/patch/20270101175848.3860286-2-angelo.compagnucci@gmail.com/

 DEVELOPERS                                        |  1 +
 package/Config.in                                 |  1 +
 package/python-threadsafevariable/Config.in       |  8 ++++++++
 .../python-threadsafevariable.hash                |  3 +++
 .../python-threadsafevariable.mk                  | 15 +++++++++++++++
 5 files changed, 28 insertions(+)
 create mode 100644 package/python-threadsafevariable/Config.in
 create mode 100644 package/python-threadsafevariable/python-threadsafevariable.hash
 create mode 100644 package/python-threadsafevariable/python-threadsafevariable.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 2c8da3de55..18280ed2cc 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -266,6 +266,7 @@ F:	package/python-pydal/
 F:	package/python-renoir/
 F:	package/python-rocket3/
 F:	package/python-spidev/
+F:	package/python-threadsafevariable/
 F:	package/python-web2py/
 F:	package/qpdf/
 F:	package/qt5/qt5coap/
diff --git a/package/Config.in b/package/Config.in
index c6dcb4ec26..cd33bd5b6a 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1486,6 +1486,7 @@ menu "External python modules"
 	source "package/python-texttable/Config.in"
 	source "package/python-textual/Config.in"
 	source "package/python-tftpy/Config.in"
+	source "package/python-threadsafevariable/Config.in"
 	source "package/python-thrift/Config.in"
 	source "package/python-tinycss2/Config.in"
 	source "package/python-tinyhtml5/Config.in"
diff --git a/package/python-threadsafevariable/Config.in b/package/python-threadsafevariable/Config.in
new file mode 100644
index 0000000000..d6e31ca113
--- /dev/null
+++ b/package/python-threadsafevariable/Config.in
@@ -0,0 +1,8 @@
+config BR2_PACKAGE_PYTHON_THREADSAFEVARIABLE
+	bool "python-threadsafevariable"
+	help
+	  ThreadSafeVariable gives a value to a variable that is local
+	  to each thread, so that the variable is safe to use in a
+	  multi-threaded web application.
+
+	  https://github.com/web2py/threadsafevariable
diff --git a/package/python-threadsafevariable/python-threadsafevariable.hash b/package/python-threadsafevariable/python-threadsafevariable.hash
new file mode 100644
index 0000000000..4fc4ac4c91
--- /dev/null
+++ b/package/python-threadsafevariable/python-threadsafevariable.hash
@@ -0,0 +1,3 @@
+# md5, sha256 from https://pypi.org/pypi/threadsafevariable/json
+md5  9bdb017702314ddd24bcb648994a2f7e  threadsafevariable-20250716.1.tar.gz
+sha256  b7d6915a72f52dc1881385d61ffa5978bfda55c2711648c95d267255c8963f21  threadsafevariable-20250716.1.tar.gz
diff --git a/package/python-threadsafevariable/python-threadsafevariable.mk b/package/python-threadsafevariable/python-threadsafevariable.mk
new file mode 100644
index 0000000000..da352c03c9
--- /dev/null
+++ b/package/python-threadsafevariable/python-threadsafevariable.mk
@@ -0,0 +1,15 @@
+################################################################################
+#
+# python-threadsafevariable
+#
+################################################################################
+
+PYTHON_THREADSAFEVARIABLE_VERSION = 20250716.1
+PYTHON_THREADSAFEVARIABLE_SOURCE = threadsafevariable-$(PYTHON_THREADSAFEVARIABLE_VERSION).tar.gz
+PYTHON_THREADSAFEVARIABLE_SITE = https://files.pythonhosted.org/packages/b1/02/ecd9c2b0da62a4f4de74b24e7de996f5aa06eeeaaa55587b7b40f3ecb9a5
+PYTHON_THREADSAFEVARIABLE_SETUP_TYPE = setuptools
+# No license file in the sdist nor in the git repository: the
+# PyPI classifier only says BSD.
+PYTHON_THREADSAFEVARIABLE_LICENSE = BSD
+
+$(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
