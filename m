Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54259606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EvfJsLC+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9yFJMsb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 79A72607FF;
	Tue,  1 Dec 2026 02:01:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wg5ccPjcsly1; Tue,  1 Dec 2026 02:01:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 39EC960819
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090487;
	b=OQ5ExCivMsfaKBB0TpzO1AmFNHGAJ/BWsngp93v8x5/2bCta0nehYPgrSCY8pIJhY7UV
	 kj+QhVdYI7qNpcOFJikmJ0E0OMEJR6mtT/TsYFnKi9hLRbVeWhrYcfOsErTCDiW0uWkg3
	 CLw5Jvz3fjE66DpCA6fMb1xUcvBlmMqo8ahJ5qBcecNkg7Jz88AXNkmhPBaMocOfnVlna
	 aLkRn8qtk9TJLdDKnCfB6+dbhnOCGiu3QmnNzTse7g4vn3WPhDzgufYn3hqPXCKmxRxO/
	 dvMobFRVgx1AdQQ5ikodLB1RhCbAKT8GjKfqTjtgiolDzvizEmwCrS68LLBOlvloHSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090487;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Um58ujmNMQqiWhnHSi2QaC74XIjmYzlRl1YZu0rorqM=;
	b=CTvwn5KU4Q3r/YrLDnPBGf1kY+ByorC2pUr27pyZhyUmWOF1h5C/hwv0LpOn9tOl0cA6
	 fKbtdBs5mXRzHV0vnANQ5t+Zy3PujKHQpw4k5hWgNpvMlJoEZQwfWWebCTqP+ZRXP78JW
	 nm86L6r3BXz1OXeImZMCBC22xHG+ayZfEPvZHETQ3Itfyqxb2dsj9v5qaRXeqOACsBpEj
	 Y8BHsdzogV55V//l+7ajsBjYnV+ocEvfW9TLqCO9vM7hOrc7z/bSuMTryD9lucpu3cUCa
	 Ougc5jDXfAus6MhgJPiA00KybPyJgDqxZKfKf08XMNFF/z1xFvK1M2ItPEQWuqF2kig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090487;
	bh=Um58ujmNMQqiWhnHSi2QaC74XIjmYzlRl1YZu0rorqM=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=EvfJsLC+qNq/ne2tZLbGTN+Lv2yBIyogYjIQWyb8AGiMREFmCe9VNHXOXce4rsk+T
	 karmWLEDf/2xo9ZYvUMIhWTezHU+ZbLqDVobtKsXkQPaeruOzRIxjYzYx4wW70zMdz
	 pwn+rhOspB+8kF3LvTVgTgAHJ8Ig74OKJLTrxNE1HKO/QzqKF1pPgp7kgGoMUsoyuT
	 3Qr0ij4VUJ6sDDNEqc+y727A8aaMf8XBS7UWRw3hbPaYPPzzE67CIudj+RBwphF6bY
	 gqUoG8DvvnVH5LIj6Ae6hdjX/YIU5svFOrOV/Ihcn54J+tdNaLnH3Z8u4aTdaBy+hu
	 dfzdwT709cMvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39EC960819;
	Tue,  1 Dec 2026 02:01:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7ED53325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6512040755
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b0DUSWABF5EH for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7BA754074C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2a; helo=mail-oa1-x2a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=H9yFJMsb
Received: from mail-oa1-x2a.google.com (mail-oa1-x2a.google.com
 [IPv6:2001:4860:4864:20::2a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7BA754074C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:23 +0000 (UTC)
Received: by mail-oa1-x2a.google.com with SMTP id
 586e51a60fabf-4d113bb814eso2892612fac.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090483; x=1796695283; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=eMhN1idMm7XBcUBgV3BadaRcXSkprJgVQI7Yyx/5/DI=;
 b=H9yFJMsbMYs8a4wEKWQxp1cnX9NMkbrekXLeKHPyROsXS0KUVMbQkUDEKpO/vXoGXt
 kEOWxVjrH8OBMnt9RyagKqC/8tSOJksTeaimvb6OA/7TH6HpCitUEdITfvz+hrW41hx8
 ERLFt/272bLlueO12+brEA+2e+w78nY3Hy3dRGHcIvkQb1FJtl0kNsZDhrYToB0ncsRZ
 EYc+ZSMm2R/9uL/OhiLZ85LNeZ9hdzzPUlKyh0zQVkBfM13PKbSeOhr2Tp4jnXYDnlqk
 1gkawM87hMNCJXGfQ430/tAwzpFTCjBWuNB5NsXTE5Dk0nNjN28Bs6u2I9iRwb6PZLI4
 IdVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090483; x=1796695283;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eMhN1idMm7XBcUBgV3BadaRcXSkprJgVQI7Yyx/5/DI=;
 b=zGmQqAHnBgFiqwk3DDVGf/eMACPha/I0/dW2tExLvwIiNq3JwJCoITGHiZDkFD4oeS
 /a2TJqorPpYPVHwl/RHr273pg0xIVXNBBoWk6XWAaS4wil8/RZhYLZTz1NJsMczzZ+rx
 EnojyBlieVYuhvOzBCeYVWVfi/Q2DFF2HO02mKjg6Aa65MuPkjkm8ON3EyL1A6XU3B5T
 Zju5daqsxvZQvuMbjo3qqS6wsLmox/rh3Nq1BlvWf28wkyk6d+tKZFnFBuvlXR3YnXZe
 vU/xw+7fldqaIn2NqcJSsg+3KrnKM4cRR+hqnhZkC/BAEeesk/DZiodT7IfJ6bJdbWb3
 5O1Q==
X-Gm-Message-State: APuU4Z/uqDJie/9gkDa56417AMFVOZopslIPx4vJlc6sphEcCezAhw+S
 h7d0wHB5amBljhOmtaiCIiY9s9OjyjfQKU+EzRH4XQHp/0+/TR8tT/KxVNC7XLCV
X-Gm-Gg: AZFdTZdSibXGAlI4JLOBOgOqIbGQGrT51Yi73CwDZH051po2NHI7L42xFhIrI0QraNY
 x/g06BKd2A2qWRkCrxX7knZCFEXi2sh/Nr+OA7zryq2qhGKUCWDIyAq+MdrZDajagPbpy7ZLm5j
 7c3n2suQqas1s5i47BJtDO2Q8RLAFzhqbeKJloEWQzOwGdZBfcnkhiYyw2+BgVBbqGH38+dUQ9e
 4N14O3X51FWQs/CTG1olhzbd1KXYm0IZzSdI1s+k25FDd4aiMSMgHybM+dLI+thgeB3bgwgJnr+
 h+HSkUvZ+MQtpnPh4mgHj9rvY7QU2vTN+5I8fx/aWvKlH7z1XDjHSxBMu1n5DYmOKxxlrjHjHT6
 0fcj0RHBJsxOdU+UsYXunoJF9M46+FEf1WrhpAFGx2r3Tb6eD6Rphyn+/oxGRZYMvMXz0JwVSgC
 BKjmSbuhPXg1EzdWplmtFOBhw4jVFslcwsJdXw5Ag+3gCP1Q9jMc4UclR7izVsnD1pXetWO1M8x
 pSAklXEK0MGJ7004sEcmdrCKb53Hm8mn/L8/iZeutdASsKOdh+ni4XJfpvAddYXkZEEHomTX3Al
 81uXdepFuvY8dgHeY++hOUkZQbgLMrdGLQ1sRfBLG4RcDc4pmiGUGAiGySOWDybgwf8vZrLgvcW
 3/doSYHAh7zwHL3JBg+9/L65hJXlseMTGd4105tbyxL8swmgf5IVCD7Aj0n2c+sao4V1F6ECmwo
 u8CBHzRRFDlVH4efYrjK50cTZ+TZWYiprfsavFBxjjhyNCHPYctUUyya/CLlFbtDiVwkknJOwEB
 YFi
X-Received: by 2002:a05:6870:7818:b0:448:6ba8:539f with SMTP id
 586e51a60fabf-4bc829913b4mr24299763fac.6.1796090482685; 
 Mon, 30 Nov 2026 18:01:22 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:29 -0700
Message-ID: <20261201020116.1873731-4-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-argcomplete: bump to version
 3.8.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-argcomplete/python-argcomplete.hash | 4 ++--
 package/python-argcomplete/python-argcomplete.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-argcomplete/python-argcomplete.hash b/package/python-argcomplete/python-argcomplete.hash
index 4a09383432..d75f8243cd 100644
--- a/package/python-argcomplete/python-argcomplete.hash
+++ b/package/python-argcomplete/python-argcomplete.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/argcomplete/json
-md5  b6553ad23016cb210399570522f90223  argcomplete-3.7.2.tar.gz
-sha256  aad8b69a0b9969edb62db0d1752354c0d50717b10e0cbb00e2a958381b9fc6b9  argcomplete-3.7.2.tar.gz
+md5  f102d62713418376c495c2f4258904a3  argcomplete-3.8.0.tar.gz
+sha256  0114d634013e11ac92cc329b3a7d886c3506e98ddc7bb23c99b1782aacc8b8bd  argcomplete-3.8.0.tar.gz
 # Locally computed sha256 checksums
 sha256  0d542e0c8804e39aa7f37eb00da5a762149dc682d7829451287e11b938e94594  LICENSE.rst
diff --git a/package/python-argcomplete/python-argcomplete.mk b/package/python-argcomplete/python-argcomplete.mk
index d93d20492e..a9a1d0ec9d 100644
--- a/package/python-argcomplete/python-argcomplete.mk
+++ b/package/python-argcomplete/python-argcomplete.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_ARGCOMPLETE_VERSION = 3.7.2
+PYTHON_ARGCOMPLETE_VERSION = 3.8.0
 PYTHON_ARGCOMPLETE_SOURCE = argcomplete-$(PYTHON_ARGCOMPLETE_VERSION).tar.gz
-PYTHON_ARGCOMPLETE_SITE = https://files.pythonhosted.org/packages/87/6f/5a73f04007ca950701765949209f068da628bd11f9c2da287278ce91e0ee
+PYTHON_ARGCOMPLETE_SITE = https://files.pythonhosted.org/packages/19/0d/ca63f1b8b706c70590d0a4acc9c3c94ea8ed4dd9c83b4f7af195868abe76
 PYTHON_ARGCOMPLETE_SETUP_TYPE = hatch
 PYTHON_ARGCOMPLETE_LICENSE = Apache-2.0
 PYTHON_ARGCOMPLETE_LICENSE_FILES = LICENSE.rst
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
