Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FC0606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CJlao3QX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e7/jSzEZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A02EA60835;
	Tue,  1 Dec 2026 02:02:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8AzmvpvtNS6U; Tue,  1 Dec 2026 02:02:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BDB106084B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090570;
	b=Mn8m/Mm69zGBZ8HSjaF4d1isn+9536Bu4oRc7MqTI6VR+jiIYzZ58AxLheY8jmFz1bpi
	 YezpCQogUH5T3a4WiENO5FkHCCxga83zEedOU3GmY6oBI2eHQe2o+oi06RWl7tJPdpqwf
	 147ozD3NRRUznnQBmQOxJOLL2p4To7BCQYXTfNc3vexuyPiyATIMQbo9/ciD0O34LromT
	 9LB8z47g5Tc9qRzRduLg+MagKrhuHwWit8RwdZp4E9YsEsQmSjdf+rI/A46EmOUHX9Jr/
	 TV3RDdDNCX1d/Y11jkaBNErjvCs9LdBxkTU+v29ZO/Ad4K9qBs95zysYy0Fvcc7CJVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090570;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=xnXMs4CSp39xkZ9Ucq+d+7PgDH46X6FNYoBnVm3E74I=;
	b=aLZMLVJMOmhCwgu8yppIbwhU6oT/cLM0UMP13WX8hXDh4MQdvjVDrK7jtxrI09TMWSWc
	 2ynvd4c5WaedWJZXOwPr0Rrbe52cDKvT5eIHZ+nKehpu6xQDd6cqByuQPksu/KsCCI8fB
	 adG2sknexqGdVUsy6nY/cwPqd9oBvI558zDOL6hwFkte+LnNxye/ZWvXQi1k/yxdfF6V+
	 nVadpSHfnpA8njNpDxkXYeWUArSq98iITNQ17cCp9EzAvCyyGob0jQZqhU5D90BxBvUXt
	 2L8zGnUsbFnqAJLyEPTi0RBA8iqKBIhKs0/2MqpspPxu0gqmlF5lomp7JX3lMDDaZ8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090570;
	bh=xnXMs4CSp39xkZ9Ucq+d+7PgDH46X6FNYoBnVm3E74I=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=CJlao3QXWg1FeVzLW5E1gX5dFvPrZyLrbnz2D2Vhhy6xaf+tSjcDMy2m1Wf1l8xGW
	 wDUYXCmPystJ8hnXDb92b2lkICbJ/Ntnz/ErLEMfM7qjYSI16cSQzbwP9L1jrkKvE1
	 YSMRaWxHJJ02wcja1tBkPEVvg7QZW5QWZMzLDNi+OlrLNpStPBPBgpe4qp6YcbUqmp
	 5FapOAqYyFTJ5yktPLcVFc4CGoHGpTfOMZufsgEIZ49IfMsjNKK9fL5GwK/lIxfflQ
	 ybFvQ0Q0URggZvx/wDPapTMpLbGTfJKhngN06F0OI0ZsXlsol2xhPZqgkl7s5hzV7I
	 TtJdWlKWDSFiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BDB106084B;
	Tue,  1 Dec 2026 02:02:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 19148D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F3C7340024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rsl_w_iofncr for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0CB9140079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::36; helo=mail-oa1-x36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=e7/jSzEZ
Received: from mail-oa1-x36.google.com (mail-oa1-x36.google.com
 [IPv6:2001:4860:4864:20::36])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0CB9140079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:41 +0000 (UTC)
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-4ad89c49e0dso3507926fac.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090561; x=1796695361; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=i5/MXD+efF7sUL2fDJ20BhihnsG/NXM2aWhbukYcRlQ=;
 b=e7/jSzEZICiCD0Wy057IqIiNardv9KbVByS5uR7FsTdUYGY1Byy74dz5tviCIyqqWd
 HP2KzsFyzTQC1d6vPy9A7C2HsEqqPqxA6aqYnQCqUtdG/r8PQOfWJFdLSGSZD8rt+Wuf
 VcZ4i28rR0whJMGF/BmNKCA7EdIE1+UHbR6rExE9b8UBnjRh6uxcWuOKWUTohiPCKGd8
 Fwa/mfohtl5+3zHjt7sg8vYNNaQFRTUAdndk3MtW6MecXYNw4yuQN0CXwVq6CLpQaMxi
 d2SX7nDReJz2tqdXQuSKFqw9eB3h5KEHHjm/Ijx+8O/z7m5S9/E+V/TxyVJzipC8xtVM
 0Pag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090561; x=1796695361;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i5/MXD+efF7sUL2fDJ20BhihnsG/NXM2aWhbukYcRlQ=;
 b=gxUeVsX9l//acCbYvA+d8HnLmKU1mqC3YpaEfXA63cPiPHUW1liv6BHPUOPcr/OHss
 Lkz0cxkBXqaLTqYgruVi5S7ZgG7tNWTwlgSu3kw2cI7/CrcV3vOP/Ro2WjXHLgPqhHvs
 q0RxZoz40lpD0gZe/+djL6LXYaz+jStidBFAsV6AFgx2bl20XqJ4PZwBmKdluI2/4jOs
 vmhABDBitbnkL+MxsGBKbveSuprKmowuiZLIqTnVFz2oS2wMVoCnGW666ePFS54yQ+Xo
 5qBkMSxPSASPQEmieNUPOw3+z6aFcieKoH5nwrbGSELnzeP4ByJZIH3pf7CWVm8E0mtN
 bhaQ==
X-Gm-Message-State: APuU4Z9bvCwOH4771M2jRBZD92BPc3FLXIUkAqMdk1TISBi96m11EWa8
 lf9B9NiDcbUcsDGl9gURqWhxRuJh9tPEZBj+JDDyH9hYlbJ+1teBCdSEAcnU+F3q19U=
X-Gm-Gg: AZFdTZcW8waq7d8q93hpI/lCMX8x0/1U6ZCY51OBSm4Jm/zKj7BYXbRK0esvTG7Njeb
 E+kghENKrgvZBELn2vetkZvdJmM2WdgwdKT2FxdrA20jemYG03+RNXYCGbngkfTEQ32lR80XXG6
 u45MrgKITP6PB+Vb/5Sw5ATWV1etwDX9cIqvQunp9yE61LFJmsx16iE9xKrpLUgZNCYazSD5Yrg
 Pgjn8rOhafdrZSJEvGmtFptrKvj4+bBl74PPVNAqglkbu6WKkT4d8HlA147VnialIz1lAOwmnnb
 t/bp3PNCnMMo/FmqSbhcAh4EXtCwvcrw5wG3cKh8GH3735ovaWTpoSyReJJG77L4WDSbE5Jyt9d
 KpzG4x4ed2zqq3oR9NFFT/H4fdwZYJXZoMJzHajW5ePJZA6eFqAGEpMQYbgQ7PUXN1sYvcx8oLT
 O9SE9Q1UxSkBdGyftVkUNxT8dIeZQ2tlVuAef/Dmb7Dq6YESr+lLLu82tCORlP9zOcKLmSRxfV+
 LAOlJ3TisGconWrNBvLRSkvvfxpE2QmfVwJE/N8LWuIU+PH/GUtOTQTfpmtWYVONifMnsMXNYu5
 XdAPw8sNKqX+TklK04rds07+GcX5/SWXhhyVWoqzmjROCMY0yX7LhLeY2iDLUqQkdjhTgPPlLzs
 VPq7mSqfz6xfrgqD+JsRzmqOQx2gXtl2fNLnDvgBjcryzr+x57hreEx3SKOjBjaJnZ+mFQybQFD
 l1hRe/F/HOXZ7qn95d8Tlg7AE5gtHKh2NyCGoHQzqY6hWXDiQZMGJBsYayldVa52gjobSlVxnRJ
 5ji
X-Received: by 2002:a05:6871:4708:b0:4a7:5eb7:ab9c with SMTP id
 586e51a60fabf-4bc83469ee0mr35691207fac.28.1796090560588; 
 Mon, 30 Nov 2026 18:02:40 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:16 -0700
Message-ID: <20261201020116.1873731-51-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-txaio: bump to version 26.11.1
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

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-txaio/python-txaio.hash | 4 ++--
 package/python-txaio/python-txaio.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-txaio/python-txaio.hash b/package/python-txaio/python-txaio.hash
index ea3d8fdc62..ac850de338 100644
--- a/package/python-txaio/python-txaio.hash
+++ b/package/python-txaio/python-txaio.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/txaio/json
-md5  e0146234551659a952c33e04019b08a1  txaio-26.6.1.tar.gz
-sha256  3ee900b2331c93457530fddbccc1a320c4e2d7ac8f9073d01c3fbe87762ccb35  txaio-26.6.1.tar.gz
+md5  c98e0c1d4706356960efe5e9ac60102d  txaio-26.11.1.tar.gz
+sha256  036e11153f7cf73351ad4d001dbda3b139941cac0708a39b8fb663482383d3d9  txaio-26.11.1.tar.gz
 # Locally computed sha256 checksums
 sha256  e7b0171093d8d2cec2db922db6d7634b5ddbb0338de111b38857d3160a7ea770  LICENSE
diff --git a/package/python-txaio/python-txaio.mk b/package/python-txaio/python-txaio.mk
index af996ac3be..f5467ccc20 100644
--- a/package/python-txaio/python-txaio.mk
+++ b/package/python-txaio/python-txaio.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TXAIO_VERSION = 26.6.1
+PYTHON_TXAIO_VERSION = 26.11.1
 PYTHON_TXAIO_SOURCE = txaio-$(PYTHON_TXAIO_VERSION).tar.gz
-PYTHON_TXAIO_SITE = https://files.pythonhosted.org/packages/49/de/52729cab9d2c8de679ad015e87f11f69e092d6fb3084eb9a39735df09ce7
+PYTHON_TXAIO_SITE = https://files.pythonhosted.org/packages/82/26/c253124dde1852627af0c9d2023bae3254a8ee6637a2c91be8d222a007c3
 PYTHON_TXAIO_LICENSE = MIT
 PYTHON_TXAIO_LICENSE_FILES = LICENSE
 PYTHON_TXAIO_SETUP_TYPE = hatch
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
