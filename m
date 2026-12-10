Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D63A606A327
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FUCdA0as;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDO5R+9o
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C427F40E06;
	Thu, 10 Dec 2026 22:39:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3TGbGluVtyLz; Thu, 10 Dec 2026 22:39:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E51E840E55
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942393;
	b=iU5tztKgdlamJkXnXD/2n1xTD+UVj8bQQb+vpJqT7U7SZ6cLzGriyYTZAcbkZOBOl0mZ
	 N1wYIhJNBpo331Ef1XjMMpvGTkUPT3RwKN4oC1vgW5B9VwGNGJoMofiwzbbmVYLJif4FA
	 jldtuy3m7hgZShbQb7Q1VcoInGhDjK4Ar/lWmyQRO1KLEIfVNyPnLqNEcb2V1rp0mwbGq
	 7HcVQh3yb19IFwrDwgRGTbXStYNvlpQo83f/pxTcbsAPX0MnYWf3j7IwoiLnOF+0EKM9A
	 o/p6CqwRQtYiMIiRTli+UmTLnSgfmCF7ej5POy1Yjjq88zA+JvCi3FGhADzwJ9Q3DRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942393;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=OwYqms5fwjjxjW3FIXlNkZ0h+/VZgrGuY/nMD81ba2w=;
	b=KcY5SWpwO3HJeRaCXpfChTX1sALm90bmdAjsFoKzZcZyYR3aMRIaDNNgayI96BH56g8M
	 CS6nO65E2zFXHCSpDuR3CI6PHsfUXk4nAXFPx8fcRze7anA53lteBHhN+j29GQIwLtmsu
	 hZisJwBzLPtoTlA3NpzizAmkUupIqAjUnaESfsbHCrcgPZYqN+l+zV5TJP46USNjx7GTT
	 uJqHU6WykOOUmyhjUodgzbY9mYTF+Yzb6s759dkpgy80TBLOUzTGGBjY1qRWw2gWFGYcs
	 wEN1eVVu+HMHmf6RvFkjfSJSXAqc1dSDXwddmMEMX4q9oZZeND06gUwdwmx45dxB+Og==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942393;
	bh=OwYqms5fwjjxjW3FIXlNkZ0h+/VZgrGuY/nMD81ba2w=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=FUCdA0asPdemAkqSA0EhdggFVynnY2YTPDcY83ixT1ppetKSNmg0sAMW+m94IQksM
	 dKsQBqKCRl8IoR09FMK+qRH0YuxjgtX4jTR1dWkjVnRoOoMJfdnB3VcjEKHo0d6Ykg
	 OIoCtXQAyDoLZ/1y8XYQk5rxi8Z8Mz0g959rnog8Wh1WuyzGmeOIM1VnH4WXmOTUV7
	 6jLFp2mf9eCKMDsc9iBAFW6mZwzyNIpYKzJ7D3WlH+NYX+dJRkGy37mASDogXb1BU9
	 iYb3copDjCd1qZ/S9fakLG8y7zHdMr/qIrxO4afvTUtQAI3qgv7x3t1rFHoW3t4LeG
	 k8ZXTZM9lWLdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E51E840E55;
	Thu, 10 Dec 2026 22:39:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 57113D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3CE1081FCC
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8pKxXcmb5RYi for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4F8A081FD5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GDO5R+9o
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4F8A081FD5
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:41 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-862aca1ed4dso151471a34.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942381; x=1797547181; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6rLhx/8I0w6UNPWSHc8N1xOwR/TSld+I3/cRf5ylGO4=;
 b=GDO5R+9opdO4yU1dTRXm7UNoH/1iqG9BmiMpDLiY10dZqB6m5UoCpJ+jBx2eZL0b6E
 RTN8cRkZVLtmSEsKzaV/VJt8rsR93uCy+OsegXW1S5MnRcwj85E0MyZTCeOmcplzSnqI
 87aiJp2HYS1eULB/AXbnJpcVX9Ex9qMS9NCuJXBwc5l4/CDSYkLyxrV1iJTOomr0Dyc4
 s1AO/ON81X/DpPUwOtwKxea7uxppf1BK3Vb6t7IN5O1ADR5TMWJWABd2DOtFYnQvYpEg
 kGAUL0ukyFlc9yfrkvWLX8R7rYwllVkyL7uyDTp1FNYnbafacoH4+lez8UHbi9F1gIRK
 dZug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942381; x=1797547181;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6rLhx/8I0w6UNPWSHc8N1xOwR/TSld+I3/cRf5ylGO4=;
 b=TsPuxFD3+1slfmuMsmdqE7yIS8l79qp/tjl6UlOw+DY7rJrUlvo7OpRMfs1n6c4fBy
 EgRMazi5q89m+HzW6PM8ADy6/DPheXXYXaQaarsVX4vDOgAuKtjqZW5LZ48Vn/Ppppik
 X4SxwaG3Yf1LAuPtdGDJZNLEZsy9ZjAYFSfiklHHwg70eVedY3S0S4L3kK+D029bjxHj
 vkJulXuD4NyBHuGgZpgjnFY4+BLUeciBSlMt3TgN/fX0a44DjToZ430+XhT1iITLzx30
 2i4XrZIUMD+2Ndn0pNTeOYlyCnyjotVh+vTkesMM6f/yVCuDStYnln3ABChnZRCALkJR
 kBRw==
X-Gm-Message-State: APuU4Z8X/Be1FJaBl1tcLefM6eDPNtvc6PhlrWUo92HL7wScqAOq0ewx
 fVAX3P4Ka2o6EDj/sOHa99Pc2y+6sCv9iZ1hXEfzmpvtATnn9sLpzPwQFB35ZNYEv98=
X-Gm-Gg: AZFdTZes57gfcPsBtTe2pDZd4WSeJI++9k66xmg0TygbHD3O4QIuKdVfMvroVYMC+sV
 Pn8wrQmvz6nB6m3eoczWZtEXAgJAR5B7Xsd3MmTOJwqOjm+oxHnYwxFQeuPC9SUlw0X95/xij/X
 IR99oRDXCuvLl9lsvLHk2E5xf+E/7oCQg5/7Ilc1/x15sVuXOfAw9X6qo5ZQqWCWkyoQk9r+b4b
 3G5A1Y1PlwnpA+j+VE1rlAleu5f9Rgawi2En3i6PbJ4IrWL/XdkZZIJRhHpWbcIzg70HqhD3EvM
 RKxJdpioQ2a3WKWSOjVX/sWBKMlPmYpTi2uiPeC8JoxtKSKI6dCXxd8Vhz+JsDCOfemv1Z8SP8+
 mTZQctYHfn5MCcAbv+6ISzXRqZtggGc4gBqnItdGmMyITrou9AHVHVHutupfooq+fQ6zgQ5B3Fa
 0Unb6u2GL3Od5Z/HnF+2WVp7YqXZgThx6/X9XFJYLOU2WIa1xyVNI4OQxiG3UmeOUlQ20Og9ShY
 GqReKekzVEDzrEU4JHB5enKcwTAocwBAvJTsxDZsaYQ1x2YpEDDWvYb0mr/LtMXjNF9HS17AHOO
 5g1h8xEtFM5vjlShpD1nNCkIUobTFyWXbVO7UnXRamggM9JB8iOm/G65DMhx2zfac51eeKElj0r
 V3h5B1mX8H1Q4q1g/Io1tGqujIyTCmgcejthGBiDZD+DsArhutShwJRgw4d5rcdK9/0gIo/espT
 XJI4hj3eBI7do5pPYUnLyof4JjCsyrzAFoHV3T2PEi/5w33W4ymx2ctLOuJSSV2h8rMSVEO1MsY
 FCF6ncJla7j5ijFaIVEIrAm
X-Received: by 2002:a05:6830:2642:b0:863:588:fd47 with SMTP id
 46e09a7af769-8645bfb7a9cmr922740a34.16.1796942381011; 
 Thu, 10 Dec 2026 14:39:41 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:53 -0700
Message-ID: <20261210223840.3536640-39-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-types-psutil: bump to version
 7.2.2.20261206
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
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-types-psutil/python-types-psutil.hash | 4 ++--
 package/python-types-psutil/python-types-psutil.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-types-psutil/python-types-psutil.hash b/package/python-types-psutil/python-types-psutil.hash
index 658aab6ace..7013c38519 100644
--- a/package/python-types-psutil/python-types-psutil.hash
+++ b/package/python-types-psutil/python-types-psutil.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/types-psutil/json
-md5  2693ddf67e434cb8ee93aaf7105eedb2  types_psutil-7.2.2.20261122.tar.gz
-sha256  30879c88d871c99f4a632cb17826ce8ec55de2c4884ed84e4f8f293b91c6439e  types_psutil-7.2.2.20261122.tar.gz
+md5  3c4351f68c9c3aabaf25f1d75a736b05  types_psutil-7.2.2.20261206.tar.gz
+sha256  a65f97235ac33751c85cee0c5679f6aa4e70fb874b2913f6ded27e44a8b0c6b7  types_psutil-7.2.2.20261206.tar.gz
 # Locally computed sha256 checksums
 sha256  295f8538c94ae5c3043301cf7cff1c852dab6a786a8ddee471e061b40d5ecabe  LICENSE
diff --git a/package/python-types-psutil/python-types-psutil.mk b/package/python-types-psutil/python-types-psutil.mk
index b1d6513329..ed417e4051 100644
--- a/package/python-types-psutil/python-types-psutil.mk
+++ b/package/python-types-psutil/python-types-psutil.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TYPES_PSUTIL_VERSION = 7.2.2.20261122
+PYTHON_TYPES_PSUTIL_VERSION = 7.2.2.20261206
 PYTHON_TYPES_PSUTIL_SOURCE = types_psutil-$(PYTHON_TYPES_PSUTIL_VERSION).tar.gz
-PYTHON_TYPES_PSUTIL_SITE = https://files.pythonhosted.org/packages/af/c3/f2b13b3a78628887c407bee49eed3e8bfb5e23e2e8407c31146269226215
+PYTHON_TYPES_PSUTIL_SITE = https://files.pythonhosted.org/packages/a5/8f/0c4152199af64069de1d2ff8d45f7b5833190216535a20136ce31265e72d
 PYTHON_TYPES_PSUTIL_SETUP_TYPE = setuptools
 PYTHON_TYPES_PSUTIL_LICENSE = Apache-2.0
 PYTHON_TYPES_PSUTIL_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
