Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CA5606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d5ATV2ct;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6b+Yxn8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96C0E607FC;
	Tue,  1 Dec 2026 00:20:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hs40sHxBDJ_l; Tue,  1 Dec 2026 00:20:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ADE35607E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084449;
	b=ohMsCARhGQuWKYoZrxzwXqogPqb7H5kMg9e9OJhOK3aWMF/gKvDiSkoZM6IlNxsfPDTO
	 5BXpRgtq+glBjAL/jNzx62Yw/3yVER1FvJkEPfp+a/hGEHrrVnNPTgOeGS3fbfKi/GdLg
	 ITCq7SL51eF+0sYx6NGv+LY9uh11GinITM0yJ+RHOC6a0M8Ht/dmx577wlmhyLT5P9XL4
	 5K15YHEsv9x6KPh5FrLtywHVy+ADCV3M7G9/ZiEBESUkwJriaLB14GAFQvAOpgeZJ4Bq+
	 9rBuOgAyouc5WOQb8JRckC6na532VGvwc59wyaaPDROYZkmStpgJQgWjyO1raLdaAyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084449;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=gN/2rLTBVniPtjChGnIz9v4a8Jy+AYx8jhfZ2E2TeqY=;
	b=pV3Q7HAN4ehIhVeTJocpTe20QAjb4AbV9UiglWvriNGLiUfsy5b67HHj1/+SfaE8HGF0
	 2/vORJqom3NteFKv2Fn4hbCznFzUUm9B8zyCfBGJ8mFuZhku/9veVrTqEWzVRIQvkyHa+
	 BcGiFa8lCihCbVxsd2urlz5QUK5siishM6z7YnteS1dLQXEbOVeE+SezIAHMcYZydC5Zw
	 TfVUG6+4cmo2wc1Kx0vhjfPSO1ViSpqFPHGF7PE2LbK0fxH3BC4H+6KPcZSgikOH6p0ax
	 U9W2agm9k+2Q2Q96D9r6S8kGMxkExlNSdfJDeopcz9FPOnOTvY9rqnOVZSpGiUWupnw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084449;
	bh=gN/2rLTBVniPtjChGnIz9v4a8Jy+AYx8jhfZ2E2TeqY=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=d5ATV2ctKTIBMxHnCBaSS5EWMN+ZYjJfCnJyHarUN/peiVJKlKtocBoGFZH2J4B2+
	 IxKrJxN9Dn56kRvgC2FQj1e6t0sqESQb1aBVZ9EnJoZQoGf3ubF0o4E4MqucLZ1vDy
	 X8x9Ow5WbHKLpaMgOGvpvsJi+rHShPyNUXJcWlekilmZVvlt4HHEbLGxXKgrHu1DCV
	 6UpCXBzDrAJQHy0/lE8lpwJEDtV7zYkArNaqNII7G1RXAMqWDIDuFMIBCDYgr1Wa6I
	 w+xbk1n9cuOQJGU28GcYs11AHA5D4Aq2/zohqqHOEQspoQUMmrS/rq4A74pSjct9YC
	 IZT8Vu6826VZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ADE35607E0;
	Tue,  1 Dec 2026 00:20:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E521D41
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2FB05406C2
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QHkQAxsbN4RT for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 49AC940757
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=b6b+Yxn8
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 49AC940757
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:46 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-7190d9bdb2cso6788843eaf.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084445; x=1796689245; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nUTYpyFvOHw7aAobRWeyAOrbmnFdMxu33xQD2CYiBFM=;
 b=b6b+Yxn8PXH6poYIRhKpnYp6L0hu02m6ZaoN5WGZ69YzzyrwiTaCWmoY3n9cJQBP/B
 PrPPt3im2N1PaY3HO4txafTNLW+3HzpJIbYiz197uvV1CXdMhHcNCfD5pZhfRxV+B2Y5
 07wdMdkPyN9m9sT1bNgyGh497JnlonlhL5KMffod1Otm1qbgiybnPwqGSTC+Y3P5OCao
 XmlRnO+7n4od6fUuEIxJ/bv/eIuVkUUMghHZQReLce8Erac+gu1oZjhHqQ8aGGAxaAft
 hUii2rynqXpw8SBQEMN2YEtI4Q6sZkT/z6oNSoZE8Cc67NRu6KHYpDwEWpsq7YFZWXjN
 Jk+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084445; x=1796689245;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nUTYpyFvOHw7aAobRWeyAOrbmnFdMxu33xQD2CYiBFM=;
 b=FZeX+dGSwtcBnY2WJS2VvjoMxubAb/Sfb5pfxn8mejeV4MGCXLgiAVnTmH0sxCwufN
 fydcgy25PTlzViIyhOqu0/aGw80khGKeFz5IzOZRCW3eUbQHgNK9esX4rtQe7HlorPmW
 HugNIOmj+Zsacu0wdBrVK50AJ3Exum9bpAANNsm4Fhg2NplCYwBKLhvptS6dtv74piGB
 3hhEE0bcohZd51YOJYgiNrLii/LY/836E1nWPABJOLTd/k8ez6vYLqyss4SofTvOrO5M
 bWTmr9bEyddCd1k6BLotwi9bsQPGg+5ziFI/wX4UZ7YFUQLFRtrr5w3iVARhazYS90XQ
 g+yA==
X-Gm-Message-State: APuU4Z/z04Ivwbx4Bc0LW6UFiDbzgBv1CqehUaEpB52B+L1JYwJTvWQx
 kz433L0qQzdZkxA6UxzZNYomAR0TU3rqeSRepk8QcPQjliOPyroX53SDhA43dEk6
X-Gm-Gg: AZFdTZeVdCeO6g2QjGnAv0YIgJaGam79LB9+Gwgtrix59daIba+FiPvcd2LQa0TyJZv
 lYJt2UvcwfexnOondXae21AD/BgBrpaY2ADMYXBUgbifIqJp+h/9jz/XDlD0+eDBAtRGeGKJtow
 zWOa6L8Z6YdAFrP5G+lUwgHTFqXYCupCrwZJQYrdgwE5bT+HFCb6xuzfLuL4FObqJDozVPyGeLc
 Mj4FI83yg3YtUU7rbW1KynQjbgd9Pw6C8NVgm1AihgU06On6vobijkOanD+vwLEB+tcAk8Rti0z
 pN+kH9ea/ZoBk7tKLI6EIWt9YcWdQ4kQ/0F+B2RyTnRnqj+axNlHeD1MeF/0Z60Jry2ro7uYpn3
 nop2ewR8oiEaxgGWf3JE1kxyZRpaW7ECJrDElLJOdbIEK7SbhfmKMJz64x+MfBbzLCGoNLrXJRR
 wnizvHr9x6Vs8pRnslImdxdMnSl8cWf/+9HeoubI0HzDzuLFdxDSEj0Svkx/5iAYsFbvZBr6BHD
 Exicg5/cMCDWqeLF33sr/4nl5gMkPnH0AHcaDjbqkM5u082cAI2lwxxR34vOU4AdbDZmgUD1afa
 H8r3QI81LYC3l1HyFlkL6AfaM1FcKQK7FgYRUHb15MPk8w3InRA7x0d+HZl/DHDXlbVPmOKrEmW
 Dcj0NeFTOcsUaeKSU7K1mJEI967s9NuBcaDAum19lZoP+tU59cLc7aKpCNmMu0t7/t/vtodLkTk
 YO5CKnoVgP0UwPhJaPPV36yW8tQoBaYV7E+AKWxIpE9SU/GUGlb/c3CBh6QaP/khCFQ2YgYYGHw
 2Mj
X-Received: by 2002:a05:6820:2209:b0:702:6977:34db with SMTP id
 006d021491bc7-71bc1c90773mr2825911eaf.72.1796084445194; 
 Mon, 30 Nov 2026 16:20:45 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:20:07 -0700
Message-ID: <20261201002025.1461003-11-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-tomlkit: bump to version 0.15.3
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
 package/python-tomlkit/python-tomlkit.hash | 4 ++--
 package/python-tomlkit/python-tomlkit.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-tomlkit/python-tomlkit.hash b/package/python-tomlkit/python-tomlkit.hash
index 8411872c4e..d1c189520b 100644
--- a/package/python-tomlkit/python-tomlkit.hash
+++ b/package/python-tomlkit/python-tomlkit.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/tomlkit/json
-md5  65f5e37b20e3b81a5ba29e8149e01c01  tomlkit-0.15.2.tar.gz
-sha256  83e32755ba1d20d9340bd069ee97e9f6232ba2346b63ffcba425de01f7e327a6  tomlkit-0.15.2.tar.gz
+md5  29b98ee9d32629824ecde9425ceac5ef  tomlkit-0.15.3.tar.gz
+sha256  b3c3020ec1a4bd469d12e31fb4da938e7f6ba758cdbec3fd9047db63120eaf81  tomlkit-0.15.3.tar.gz
 # Locally computed sha256 checksums
 sha256  f2f9b460ba719da6626add264d3782f275a4ff7aab677beda08b330911e23adb  LICENSE
diff --git a/package/python-tomlkit/python-tomlkit.mk b/package/python-tomlkit/python-tomlkit.mk
index 5dc015533a..15a9ef6868 100644
--- a/package/python-tomlkit/python-tomlkit.mk
+++ b/package/python-tomlkit/python-tomlkit.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TOMLKIT_VERSION = 0.15.2
+PYTHON_TOMLKIT_VERSION = 0.15.3
 PYTHON_TOMLKIT_SOURCE = tomlkit-$(PYTHON_TOMLKIT_VERSION).tar.gz
-PYTHON_TOMLKIT_SITE = https://files.pythonhosted.org/packages/08/72/fc01563df95c189a9f65850096bdc205bc2fe37da6c740cd64afaf18d07e
+PYTHON_TOMLKIT_SITE = https://files.pythonhosted.org/packages/c9/85/4a7c68111c057a6498f5bc721ef93b388b420bb31d7020759f18a5f0c2ec
 PYTHON_TOMLKIT_SETUP_TYPE = poetry
 PYTHON_TOMLKIT_LICENSE = MIT
 PYTHON_TOMLKIT_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
