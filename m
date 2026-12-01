Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7961606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SP69pCk0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kyz7EjPV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B300A60802;
	Tue,  1 Dec 2026 02:01:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LupW5nlizGMH; Tue,  1 Dec 2026 02:01:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BF37D60822
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090490;
	b=fSLlVyOgP5/YC7WxBm6Fd9sf+8ITOr4m4IGtJCaI4OzTCtTqlRp9yo9Q3je3u8A2iiVL
	 iNl2ZJGmTGyKJ/hNz0Q02IslREdmW4/xgRbsjWfPq9doezTuUbfP2K8AzoiQllmfa0EmF
	 Ts8U+PI69VoR4ofZ+dkKVKUAWX7gLnh/496+5urWajbp/0oP3ESdDzeVY+OSyHAopiiAn
	 bFEQz/P8P4dI8blpGfE4jxSLbiwYlh+M7a1ODtcH9bPYxk/ljlYRozXgqjmDcnnIReCjB
	 1IEPKmiGWML0cah3Jmr1T7uS/C6TnAW4NFdmt6za8UQVQxUTYWUOgYiG2AEhLgDBesQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090490;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=eJYV2/GSgQhlAsILU+iq8Wc3VbOrEEk+ZbpFFZp8GK8=;
	b=KJlZyPV6noZsCQEGq3YC1c3D4iW7RF5EG+dUFj++tgUxzALu8MohZwKFIDrb5Oze8Gjm
	 b69xub+QKy2NESJvaJI//+tjSFQyQTJwGS9lWFUq0KZf/pT01LR8QzbaEROVO5iKR33B9
	 943mWP2wrdp67Q1qDwmvenc15XLaHMivVEnkTUbVkbr2EcABsv2Tmh259OulXeZGt3ZrS
	 GkDq6uysrpY0Ff35MJGIAkqjoU8ChMSvdOZJIb5P72nLXAYuZRUy1e73+wE9furK/ARR8
	 K0SnPFaE3ImYktfiPQjKDbtrY1jAarSkOWDLqF+KQ64cYtvQuQmvo0ADnJol422Qtbw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090490;
	bh=eJYV2/GSgQhlAsILU+iq8Wc3VbOrEEk+ZbpFFZp8GK8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=SP69pCk0cUFgfeDhCPmso3fLxKKDdNF73FZ4D53xNigA/mTVH8l3uMEoSEMgdsQdZ
	 goKu/TDETgGpSGDHmI8PUY9issgQw3lIRjpSGL6ufIu12+a+7AA9ZHEDdK/OlVn4lX
	 DuWQm3ULZAgh9aZn1WbBmDkr3KkePJXLeezXImld4Y1Sa7i1WCJ/vNIRNlli443Jaw
	 RsYPkLANkhJEfCcdzWXkW0utIENMDGomGkIpOUO9QCnXCRlr73gHGSYyPHhPZ6lGro
	 01SQKqG+WJEmNRY8EDn3KnRdTfmc/3GqzXXnCW8ykB+JWTy5oJj6m5CeKpT2O/KvzX
	 8L97HdRfNGK4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BF37D60822;
	Tue,  1 Dec 2026 02:01:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 55D1C325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3C46C40122
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TQ-6nvAt46LI for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5785140024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::36; helo=mail-oa1-x36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Kyz7EjPV
Received: from mail-oa1-x36.google.com (mail-oa1-x36.google.com
 [IPv6:2001:4860:4864:20::36])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5785140024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:26 +0000 (UTC)
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-4ada9579947so6884204fac.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090486; x=1796695286; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=eoub1kp7xqGQ4H+Nd/ELHV5Sz07+Y8kgko3zsdGU94E=;
 b=Kyz7EjPVouxCq6b6yQ94ZWBXi3kjqb9uLETnBTzcp47Ma3lm6iZiL+TN2AkRUSe0AA
 2bWZdsUB/gaTYCa4qbtAu4Np5bvskZHaCYKf2OWf34a8U9P/6RECF8vlFv119nHxmemA
 VYjSHeAVxXbQdr37eQ0waEFpvdixy6fny2iSpwWq4r4RAoBLy1UATNreYB6aMsoEHyAU
 +gedOLeI+/aw0C1XFABt1QVnA973u/URo+j2uAE/zj+xjxKtLjlRBA9dd42KYSBvP0wf
 weX8OsPIP73VKR433rudc87EVemCDaEj+cF1bwR0dpbgO12CA04R2cbAM9wtavB7gCJw
 R4jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090486; x=1796695286;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eoub1kp7xqGQ4H+Nd/ELHV5Sz07+Y8kgko3zsdGU94E=;
 b=IsZ15MwFk6/7gk/gPuyigTWXorY3I6jOS0dkoLrYWBeSOgSr+b2nRmftFWEylFVTvN
 CZ7EB6PLGQ9FWLLrj6Hl2DtNJF8iSakDoZb+9SsvGPtCLlOXbwszFwaI8Nc0Q3Mqaxur
 aCcqxCTqdsQKP8na0VX7Oy8UX5+Clw7+kVTHSHMPjSzThuSksPxpVeP9bKHKiggQu5JE
 sNeI4fxLHg/URPw9Ek8JeLf0VLEYJby+hjQILT4O4QeS2NEeuuGVJXVPbyzqe+wXtSii
 qay/cWOl8I00z6d7DiEPNRS9SXW4vi8aAyG/vTkYgBfDJYcFImbcdAAIdQQudme6J9DT
 TbiA==
X-Gm-Message-State: APuU4Z88zYb/MhdPJpWxx+4PWHRRtzPMv+LH2qXOPj4RU0yBsiD4DiWo
 9VmwYB+YqPKZE5+O0mzSO7Gc8kLuByLlskG3ETvKXE81QO3JI+n+KRb7yctIjXYh
X-Gm-Gg: AZFdTZeirrKRxXP5VyaEmWg2GyBopSplCvI0iV0ZJ9pd/avmAARqRke7UuWeEV9vUOw
 vUw5zPxtiBb+H8cNgoz6bYbG1j/pYTyRU6VvRkvbXPe1vP8kQFRXtWLCnYCoM9xaCuIOUTmmjAF
 KAYKVHtygIaClalaBhjyya2lK8E1iNiDHUhpMJk9Rsls5be0HgZ8G7A4sWqe9OYO1/VxYX4NRQ9
 gUSVtcR3ptsl0ZFioGlAQDluNBdoVK6NvTxneQWBRGPmdTkvGT5vo8QozLep0aDWjZm4CB5K1YO
 9BkdrQlw3zNbxQHtZSJPoiAEsc7b/kK5+UMjpVuap7N5+Lcp2dLONyx9l22+dGB79W6f7f/2Zhk
 J0MAw347bXRX0l0lFbjUkLlbwxd2RADoInjy9n0Gw9q6BqAVgY/oXkdjweA3AGk6Yj4C/0vLrIO
 pdK86N1z5JAi2dhF73FfKJGXJycL8hNIS3u1ST54HFssIwVq3PJs+/92hTqbbHEEqcQzGzI+Ktq
 GSeBgfh1vQiN6ILIbs4k4NrShrc4LYnKz/0wnz/9Ef2si9gZj4QBJCz90WxufpR0zHXDHSeTCKr
 lmQ/mG/tqxw99BpmrELEmcsauN3F6WX3c7Qa2sekDA03Ej+FqZdT1U9O753XBIINv25UrVBfvSk
 wbn8tw8OnO3499ngYRhxVtLH9Z4eSRvp5fBBijDUPAgswnomVGZ7YOxWGDqPIqtg+cu6ml/ZSZq
 xUaSQO4TsfXDkeouyVTIKuYNmUMhY0W9GyuJ9OsCP83C6OMoOEA8EdO2SHC6wWAL1h5IwtAffBv
 o4S
X-Received: by 2002:a05:6871:7429:b0:468:2c18:a031 with SMTP id
 586e51a60fabf-4bc802e7980mr31906934fac.12.1796090485852; 
 Mon, 30 Nov 2026 18:01:25 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:31 -0700
Message-ID: <20261201020116.1873731-6-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-autobahn: bump to version 26.11.2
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
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-autobahn/python-autobahn.hash | 4 ++--
 package/python-autobahn/python-autobahn.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-autobahn/python-autobahn.hash b/package/python-autobahn/python-autobahn.hash
index 0687a6bb80..a1dde7c6ac 100644
--- a/package/python-autobahn/python-autobahn.hash
+++ b/package/python-autobahn/python-autobahn.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/autobahn/json
-md5  f920b0a74a14a9e048178cb5958db98c  autobahn-26.11.1.tar.gz
-sha256  1a081ca27ad5a0a04d3c7ca07b2caa6d324b8004383e36ae6eede1d5053e23b0  autobahn-26.11.1.tar.gz
+md5  3fc0a3461949051290282072c5d88c9a  autobahn-26.11.2.tar.gz
+sha256  01565594de3e1d1aaec7145ef7d6d67ec1c1f51412f6aa426e33f8b787b17bef  autobahn-26.11.2.tar.gz
 # Locally computed sha256 checksums
 sha256  ff61657bfe1984c96d932fc0423268097b4b588bc57d47c26e8d680250d6c76d  LICENSE
diff --git a/package/python-autobahn/python-autobahn.mk b/package/python-autobahn/python-autobahn.mk
index 4ea2cd5a98..6c93e566b0 100644
--- a/package/python-autobahn/python-autobahn.mk
+++ b/package/python-autobahn/python-autobahn.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_AUTOBAHN_VERSION = 26.11.1
+PYTHON_AUTOBAHN_VERSION = 26.11.2
 PYTHON_AUTOBAHN_SOURCE = autobahn-$(PYTHON_AUTOBAHN_VERSION).tar.gz
-PYTHON_AUTOBAHN_SITE = https://files.pythonhosted.org/packages/08/15/694ed91f8f28d8c74b424a8a80208d4f221c12ae5d2fbee4d5041cdf1d0d
+PYTHON_AUTOBAHN_SITE = https://files.pythonhosted.org/packages/48/ed/60f8f640591e62f4adf3441a950e917a4700a9703b24be287b8d9713b713
 PYTHON_AUTOBAHN_LICENSE = MIT
 PYTHON_AUTOBAHN_LICENSE_FILES = LICENSE
 PYTHON_AUTOBAHN_CPE_ID_VENDOR = crossbar
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
