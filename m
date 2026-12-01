Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB33606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lSXXNRjA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqwPn4fm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F7EC60AC1;
	Tue,  1 Dec 2026 02:02:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2qgZfEHm3jdm; Tue,  1 Dec 2026 02:02:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9A49160858
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090544;
	b=eTjX6QGix5X2Ri1/HhK0YjgPy9hrgqt0ljI3oKX88qTJ296HVjmqjv9CELcpByY3zfSW
	 rrBIyui5vMhvC608MHTnHkCl7agy8W+l08n+X7KwGR3Qztw07M1agQYbC2cgp079zdVRz
	 2dwK43xRyylpwUMKDk2k5P3VHkrSS4HstA+985XGvLFXZFMPLlxcjct4dJ/yxgk3cnA12
	 jJrDQXxbvAi4WVP8eHpWgNMZJL0GPuLjBg21BVQy+hlvgds5WVJ+Dy1CEzuMM8MvkJUI6
	 uYmPX32ZqDC7ZYqgi3tOtbOWjCP1zP9uHw3cfR4fqnEW0XmzcVSGWPVe83OO9f/mo+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090544;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=S2M7OnLAa4BBSJyHoNmffyQuJP4NiKny0X7EKL4JWdA=;
	b=NTwXm0EglxoZiVvolijyl3FVR3lD6LqdL9eeRldK7N9LlWHzFhrD0rmaRs56A/F2zWcS
	 kzkONoa1UT/M5aYyPO61nCcGpMjS2Rs3KbcktETIbdJ6IQ//iVfcLrRTCCGJxbkmYyka2
	 i+LI5lwHLBxGdGKKDSLGIvopcsJDBYx9kZkao/mHmASl+LEQVbMcChWZ+BcaMaV4mtlkd
	 KVMPGRjSpdq1d8NxnaEf+MpRkfr/JFVpqlScmRQ3z/pN7etB4Y3T2IF8W9SGpRBIvLu7U
	 YBsWwAWvsvUlDvxc/601eQlyfIDBVVFpp6SSajWFWaPwLIxdc/gcFUAdc4rNymGCg4A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090544;
	bh=S2M7OnLAa4BBSJyHoNmffyQuJP4NiKny0X7EKL4JWdA=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=lSXXNRjAlg9cIL7muNPND05psAl/F7vQVjlCR+XqGV+B1JmNZKTLJCnjTSqle4mCE
	 2uZIyJPLLbwzrhWzzSMWSuGz29gG7KyIgIMibPEL0DG8h4186OjdokyYJUaEgEXPo5
	 dRW8eg9m9DGN4/CGXi8RTF12uQxmPoA7mVNsrNac07EIbtre5N6j1zKi/cNemzRxsP
	 qq3Av9zcLZLSrqnhltqsa44UYuOtpM7ohF40hu5SoqoeBiZuLnSRMO91lJMeo9q/Me
	 pIrl9wuJ/VKQFkqjUVqwE6fV3oZX4o38594qti+08DuOXI0Xb5nSuDoS6v5RxDmY+y
	 QMcnZU4J1o/Kg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9A49160858;
	Tue,  1 Dec 2026 02:02:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F2117325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E457F40122
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2fCxNA4w-i47 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 18E1240079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=eqwPn4fm
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 18E1240079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:16 +0000 (UTC)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-486f013db83so3570960fac.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090536; x=1796695336; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5NlNMMq/tfCKPdLGA/OboeGgOlSaHt9B7Ajh70pzg+o=;
 b=eqwPn4fm8B7FX4lDyvIfB3sEdxcJ9l3jso1r8v7V+ZDAcYSYMirLt/oajBoqHJU8UE
 1HhpZV2+vnL8LdP5SwHeGNbBmCWrSidQEv2tSn1rZekyZ2PJeszmD6pVZIs99fwlonx/
 7pkZ44idviYlAfBHdjyZj/kJJGl91Kxj9/y0j+fMz7T9VgnVZipQ/LuIm8KpoaYL6eh6
 sEGLupXCxp5/UJvABpLpbZ9NdeVYwEmoJEi/ZSlQUhcEmnsRJ6slcltBVXXQZw3qOwdt
 52Rr3MAoVgBFnwK1FWF5hEynnC6UkrOYNz+RSTkCOCZatWP7timp6+dPecBjn7uUixnW
 krmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090536; x=1796695336;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5NlNMMq/tfCKPdLGA/OboeGgOlSaHt9B7Ajh70pzg+o=;
 b=SEuTYwxlt+zs/CIPgwZ174sJxs4URL35PlF6aU0ojaKV3zmpf1qwMkcccUw3hEP5iE
 IAA+e7DgXARI2qWj5M1OCGHGWTTXfV3Tgs1izgo35usQfneLHd4Q6PX19U0TBr0SiPlO
 FsnGFq0hwdpQ4kHx02ZKEakFsubvNranFeO2t7zkyZTxaS1Kd8hkYH31o7QzFaD6uupP
 UkT7CPNVXPU8gIZPmy0o+GThW+DQN3pPAckemHJxbDTK+Z9xw+Nk4a+UzHv/XMwjh3ff
 UR/BCbCUSdmNYdTtJnpVwjyzDc3xTkBignD1Mcss/ac8WPvONuWq3MoUlTNfx10suiR1
 2KSA==
X-Gm-Message-State: APuU4Z8Os4QCru9QXLWJ4wIt3+uVurrLhunUKSvZW/gVe8Jg4WuOjo/0
 iMkfiDccEXcxnhy8Ag1iD7GXn1+/Wa1ifDOPrpUMY7JtL88hy74LZB6zaLAvWjKe7SE=
X-Gm-Gg: AZFdTZfAkQJvSTqXQwlnnaxZD3ixbaauLYWdCE3ii2DXPzVdGVFNOolD3aEFTBVQnSG
 JhcS+jazfrTiZrrVd5cz0lACCHmR3Uqs8luzlEZCkWT963hMbfDU07Zi4iCc4W0xWdIDuX2AOyT
 GUzRJf6g6RphtaNP4Uixi9sua6J23h5DYRESH8T5jL+J7FGKX3tKuOpqSvcRBidvTGhx1H7/2tb
 BSId1MpLISV83AtCkeqxEhyBJ3FB16wkuQhf1nJcQ+ZXtlDxpn2D1QCu1QHAgLc/dvfsYMhtsiF
 HS7V2Bq+clo9MqOP9qZ7JXU+fna8CoiuoRUWsWarK6B4KRJb2mqe34lc71qIr0HbYv2Vqk6DtdG
 NlLy0l5nLMctDEyTHGVR7fNgfDj8Lkn4mQvFNs9trLnMuL0bvdoJHYr/RW4ksbYrPIuN9cLhwfR
 Qk8Y0ZnLy9ml3kZ1j62nnmup3vsDfMvFN47pjr2IkVGe+qas/tiRlNngoLq2iChJh74xa5sICum
 z3pFQOesdfL/pJ3aFVHbv024kgPafuCvnNlVitNM04g9LzLzC8EekpcMdeO/J6UFI2KHJR0shfq
 rZpliRNiosukqaAKt9yY1z6CpndeUJXUdJSFNX6z3kZZmBcoWfNxX/nzCR/LKDj45BWx6q0Qr0W
 buYX/oudQBQPIlro/Yuk2kAONPgGVCX6nykEEcvN22TQtDkZGBU+8ttnhtd+fQdLM4xG+7ENbVW
 4ixuF+D8rJkw+iqspurJZ5trhRY6udsA4WsgqfRmtYcEtwzczVReJWSRXtHLOZZm0pWLFmiAuR4
 Cr5
X-Received: by 2002:a05:6870:6b07:b0:4a6:f51a:7f67 with SMTP id
 586e51a60fabf-4c9d94e32f6mr19979512fac.43.1796090535787; 
 Mon, 30 Nov 2026 18:02:15 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:01 -0700
Message-ID: <20261201020116.1873731-36-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pydantic-settings: security bump
 to version 2.16.3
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
 Manuel Diener <manuel.diener@oss.othermo.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prevent the default secrets source from following symlinks outside
the configured secrets directory.

https://github.com/pydantic/pydantic-settings/pull/1138

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 .../python-pydantic-settings/python-pydantic-settings.hash    | 4 ++--
 package/python-pydantic-settings/python-pydantic-settings.mk  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pydantic-settings/python-pydantic-settings.hash b/package/python-pydantic-settings/python-pydantic-settings.hash
index 2cec53fc8f..0f871baeca 100644
--- a/package/python-pydantic-settings/python-pydantic-settings.hash
+++ b/package/python-pydantic-settings/python-pydantic-settings.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/pydantic-settings/json
-md5  67010dabd98141ee3ed3173baf9e2bf8  pydantic_settings-2.16.2.tar.gz
-sha256  3dc08ffabed2bbd5dc2dd55ead7b78b4e4c5cd776aecd04310db5f1224caaf46  pydantic_settings-2.16.2.tar.gz
+md5  5639dbb6273430e5751daaf95e7aa970  pydantic_settings-2.16.3.tar.gz
+sha256  10e36f616623ebb586c05ca3d3cd22927146869db413d4f14c20c514442a1337  pydantic_settings-2.16.3.tar.gz
 # Locally computed sha256 checksums
 sha256  eb355a753e020346d33d83bf9769135b89fc610568ac531a01c295bcee7fd998  LICENSE
diff --git a/package/python-pydantic-settings/python-pydantic-settings.mk b/package/python-pydantic-settings/python-pydantic-settings.mk
index c35db1d675..566356249b 100644
--- a/package/python-pydantic-settings/python-pydantic-settings.mk
+++ b/package/python-pydantic-settings/python-pydantic-settings.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PYDANTIC_SETTINGS_VERSION = 2.16.2
+PYTHON_PYDANTIC_SETTINGS_VERSION = 2.16.3
 PYTHON_PYDANTIC_SETTINGS_SOURCE = pydantic_settings-$(PYTHON_PYDANTIC_SETTINGS_VERSION).tar.gz
-PYTHON_PYDANTIC_SETTINGS_SITE = https://files.pythonhosted.org/packages/d0/31/21d21e0e38a8f5f7a7f0cde22820117b6d17d6bc36f348129527f915d7f4
+PYTHON_PYDANTIC_SETTINGS_SITE = https://files.pythonhosted.org/packages/59/28/227c843eedd29bd78e132e5aafa420d83154b10465c312f9c21ff2eaf77d
 PYTHON_PYDANTIC_SETTINGS_SETUP_TYPE = hatch
 PYTHON_PYDANTIC_SETTINGS_LICENSE = MIT
 PYTHON_PYDANTIC_SETTINGS_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
