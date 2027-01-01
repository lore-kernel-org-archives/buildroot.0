Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23F2606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZnYx+jBU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2MYAW00
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CAC6780C79;
	Fri,  1 Jan 2027 18:06:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aAw8RMpA2kwC; Fri,  1 Jan 2027 18:06:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E3A9180C72
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826779;
	b=XUDWUD/PHj1kU/5hRfOg0XO/r5zOrxbOCwhUb6/zFvVBdaC6deGiDtoLdN+rYNbgs+l7
	 OxVpPq3eo59X0tIunaSU1UHfcO90aLTlF9Hy4MnHsSfG8Z4+ygKGpi51fW2jvMgqjSgvN
	 hwzq7WFtJfmUQueH4SFfderMQcXFieFOBOWy2HaNl90PccwMmTdM5scGbxZpDM1VKHO8w
	 a6DUT67Hw/ihlY3FFG66oYSYdRbNjE5+uCfAU15hvXKCJ8Uyr+zSmnHgHAUl6zeIMerqB
	 7h51s6gzzZoU9HPgb85auzGwWoZ7djNAY/2aienEpaso16tOmvw5Ky2DxQJxZmD4xfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826779;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=T5KFhSDQkWAM04WcYd7Q+2ILY1+qJ4q4WxX1DE/XuNk=;
	b=SF/Ivvo+dYtHkc6gMd6MchxNulfWd4hCdcpshflc0HPBzQFSx1koVUdGjL6GvV4BIY87
	 bxLSS2VB23l5cTA9s49Szyjzj7Hr3eYDlZQtJuSgPXQ3n6bunpSO1hSrULllWMn7lSrqp
	 iZRr37zQApetWaQjDOFaSbq5LdZBz40r2uHAgsNSe1gGqLs76gANh4P7C8BxqJVundx0Y
	 iQf9IwtUTqKzbDPPpbc7/P0jQJN7tHsH4/bRfF/am+axtbZTRJft8Uk1iWH8D43TA96M3
	 bOc+YXN1d3oBUTgifd7VARCo796cZBrY47Hf7HseQGReARuMblZVKGJceAeuRBfEWiw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826779;
	bh=T5KFhSDQkWAM04WcYd7Q+2ILY1+qJ4q4WxX1DE/XuNk=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ZnYx+jBUV4ll382N6C8w2f1bJGmJ5ZOU+3hthiy9HNRgcrC4N3i5IZBZVgNnLIokM
	 4rLqHbTPLVQ5SEAaKrfalGJ+jGM6MuE+yDmk+wON3YrEMh88E434T+g8IYxkPFHbwh
	 4pTiD1zK2lveVi59LLsZziVZiN7M3EQyWID1F/QULQAWbRdpp+pJPW+BAtfMGyIzUN
	 b305RnJZu2UK0VDhoMLdUwVkbBnxRMWusjUUwbohJye3LhWz4dqeOgmW/FPiAAjEON
	 2z0sa5u0Wjge9bg4L44TubWD15rgCDoTkgOTiW2+9By+fm7kV4zup0FvsOPifMz3ox
	 Z47EkyM3bO4wQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E3A9180C72;
	Fri,  1 Jan 2027 18:06:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D6F3DC7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4F99E40781
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kxV6SEYBVGUy for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:06:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 207C54074A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=m2MYAW00
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 207C54074A
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:06:12 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4f157907a7dso3584346f8f.2
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 10:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798826771; x=1799431571; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9KcljI6n6eQonbxwRhXi6j+IjT8Glu/vLqnqTGRljHg=;
 b=m2MYAW00OXu9GFp145ax8ujhAxSD28kHpiPLVV+OMNiWBIYNiFs+MyiY/Y12pVICdn
 tSVVG9LfRTIwyZcLxRS+cRGsTCIsgQNzIM673yvcYpWJy8s7z5NjRJ9amh262zvgyVIh
 +E5pUD+aAU3dgWS9oclKH0+CozN8CzIICC0wggf+kDsF+F74QBYpC+WAg5hCV2KTB0tM
 1FVREByMXy3B0iWbgtr/7kKEGwjQALCFkI+fqTli+QctA0pGtW8e6ttafMzQ9kwdbtUR
 ustd6+XYA+Q7T6tDWgLq7i+pUn+8jGXSRhyk0r9WD/dqFFEQXgYph18t6m7rNyiUSUrE
 9v7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826771; x=1799431571;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9KcljI6n6eQonbxwRhXi6j+IjT8Glu/vLqnqTGRljHg=;
 b=A8qLATXUrfAYnDRPLIi9ydBJBfqBkThA63OfM+gOEPJy45GLX1r/2ipZxertbDGDYE
 NKwypoAFcQ5vI1esuta1jjjGjWZML70b2NFEPx+m0I1Lf4Pfzj5NKm1RsLtssRwleEE/
 h41DKprUM+e9VcgBEf2h4YZpAC0+xEBQ543K6XvZ84ViXUidFlxkHTnidCEjCXhGszyc
 IPNXn/vOfQrXmmwgh+gXyX34Ckwo/5YSm3yv1Bpcpz8zZb+AvyMWjXctrPeXPi8El7Ln
 oxtxhaFWTsaerukWxbI73PGyJnJTmBZIhZT0LbnZ0aXBLfTanKHYRQOSAtrfcXND3lu5
 p3jg==
X-Gm-Message-State: AB4q+uF0qkhZi82HkjkieZn+a3dbvVEcvkHcTtag0GLfRdmNKiS0exn2
 QIJloveOwY1s1bQ61ooQ4+VdbcRbkty2jE1Xx/p2Vf6ojXpiCMK71OtOEJzLbQ==
X-Gm-Gg: AZFdTZcTJF6iIJr46WHtGhjviOPHttiy8CkvPi0RNR32IBE2pxnunFrB4hWs0V8O8uR
 OXFlT0Jvo0ZAHFU0jzuSILpHU5eCTAK87A9uEweYWME9nOh2iFyg8LKN76z/DQo4MdcHhjBi5pn
 4AZP2GApNjnMr+VLrzuQgQj3nL2WcPg2ravvqYRuUC9sRwY79K0ZqDawuOCtiHu39uNZGqp5e10
 Zp60V3l79eYzTJGx5+xcGBlxr7mR3kg68HhyZRtrZ2aZAC7PiLOTeowkdnPN7kdSt7Voo350Plm
 YE2g/PF8ghexLsA+Nn9P3TZQlKAkHAoJsERSrRy7lhg5YCHiRnN0ZHXM2IwJMoUaXbBcCQ1Ic2J
 PXj1LgWhzWmJ1QpKUGRInc6nxaXEI1qch7yQ7CZVhRv5cqJZJtb5DlaMUgX3uCNNh074aOl6peq
 UAN9UKZqHsrJn/aXts2HQ0LTqWERubO9VpIj7egqZ9ZvpGUEJqJSNUNLIJJU9dY0M0o71HuY79q
 mMyx3XxtKvPzL9Rpwqnr/oGY3lqaLyEMpsqOe4AoQIi3RYXCUfmRu6oHLoNJ2JHVyI/kJCxDx9Y
 a7/xmgzNXIrvBJeJ/v1qViWicW/dPDWrC+0lOn6FHRnfV6kWYHaIgj14kJxUW41j34nYwD5v
X-Received: by 2002:a5d:588e:0:b0:4ef:bb6f:548c with SMTP id
 ffacd0b85a97d-4f00e1e62fbmr51607591f8f.52.1798826771030; 
 Fri, 01 Jan 2027 10:06:11 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f227c175f1sm815962f8f.7.2027.01.01.10.06.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 10:06:10 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 19:05:59 +0100
Message-ID: <20270101180604.3981957-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
References: <20270101180604.3981957-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 3/8] package/python-renoir: new package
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Renoir is a templating engine designed with simplicity in mind.

py4web, added later in this series, needs it.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/python-rocket3: new package, only for the context of
    DEVELOPERS
    https://patchwork.buildroot.org/project/buildroot/patch/20270101175848.3860286-2-angelo.compagnucci@gmail.com/

 DEVELOPERS                               |  1 +
 package/Config.in                        |  1 +
 package/python-renoir/Config.in          |  7 +++++++
 package/python-renoir/python-renoir.hash |  5 +++++
 package/python-renoir/python-renoir.mk   | 14 ++++++++++++++
 5 files changed, 28 insertions(+)
 create mode 100644 package/python-renoir/Config.in
 create mode 100644 package/python-renoir/python-renoir.hash
 create mode 100644 package/python-renoir/python-renoir.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 72c1f30028..2c8da3de55 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -263,6 +263,7 @@ F:	package/python-minimalmodbus/
 F:	package/python-ombott/
 F:	package/python-pillow/
 F:	package/python-pydal/
+F:	package/python-renoir/
 F:	package/python-rocket3/
 F:	package/python-spidev/
 F:	package/python-web2py/
diff --git a/package/Config.in b/package/Config.in
index d7dd9775c1..c6dcb4ec26 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1402,6 +1402,7 @@ menu "External python modules"
 	source "package/python-referencing/Config.in"
 	source "package/python-regex/Config.in"
 	source "package/python-remi/Config.in"
+	source "package/python-renoir/Config.in"
 	source "package/python-request-id/Config.in"
 	source "package/python-requests/Config.in"
 	source "package/python-requests-oauthlib/Config.in"
diff --git a/package/python-renoir/Config.in b/package/python-renoir/Config.in
new file mode 100644
index 0000000000..037379bc87
--- /dev/null
+++ b/package/python-renoir/Config.in
@@ -0,0 +1,7 @@
+config BR2_PACKAGE_PYTHON_RENOIR
+	bool "python-renoir"
+	help
+	  Renoir is a templating engine designed with simplicity in
+	  mind.
+
+	  https://github.com/emmett-framework/renoir
diff --git a/package/python-renoir/python-renoir.hash b/package/python-renoir/python-renoir.hash
new file mode 100644
index 0000000000..21518d4247
--- /dev/null
+++ b/package/python-renoir/python-renoir.hash
@@ -0,0 +1,5 @@
+# md5, sha256 from https://pypi.org/pypi/renoir/json
+md5  eefd9d077e5baa2c2d17225521449f46  renoir-1.9.0.tar.gz
+sha256  2b974e35994755610ef092d1cc43cb72e2915b0d52afb798bd428846d194142a  renoir-1.9.0.tar.gz
+# Locally computed sha256 checksums
+sha256  3cac196111bc66a9134b3590f190075b11c912fb29b61d4c8c1ee347e140bc8d  LICENSE
diff --git a/package/python-renoir/python-renoir.mk b/package/python-renoir/python-renoir.mk
new file mode 100644
index 0000000000..b45099b3b6
--- /dev/null
+++ b/package/python-renoir/python-renoir.mk
@@ -0,0 +1,14 @@
+################################################################################
+#
+# python-renoir
+#
+################################################################################
+
+PYTHON_RENOIR_VERSION = 1.9.0
+PYTHON_RENOIR_SOURCE = renoir-$(PYTHON_RENOIR_VERSION).tar.gz
+PYTHON_RENOIR_SITE = https://files.pythonhosted.org/packages/a1/2b/15b3022864a5c7cc92821b85fa1aee9371d80189c0bd1eb373d5543d951e
+PYTHON_RENOIR_SETUP_TYPE = hatch
+PYTHON_RENOIR_LICENSE = BSD-3-Clause
+PYTHON_RENOIR_LICENSE_FILES = LICENSE
+
+$(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
