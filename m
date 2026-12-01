Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC1B606A325
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e3t5US9Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHmvV8Yp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3DAC660880;
	Tue,  1 Dec 2026 02:02:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6CcWwB9DT3FG; Tue,  1 Dec 2026 02:02:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2D3FF6086A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090520;
	b=fbg2jmmCfhP5pz84e+Mx5dyjMwo7lnVuRAWbx30NGGiRlGrmmQruHKsSGtbuwJ39HLHq
	 0SClEpRpOnHhMUQzQg5MWmm5fzcVW5VJ7DVs7yRDDYRjY5ZU5UWbUTkBGMAhyvqcrB9zo
	 3bAWuZucsPdNq+R8u3Y6Fq/zGKZWYsJ9G0HwZ329XYN/qi6wwRPf+t5fv+0x2zZJTRu1v
	 JzhmOmstLOltP3zV9ECngYekyILJrl09FXRb38k8iPNwsZFWilaxY95b2dS3yqt5j7Jny
	 wDRzrs4Enpf9wczTGrIOnWzQBQqWg2usdp8n7JekP5gjdyISPRw4n7hz/tGxSiL/jzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090520;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=N1urTIPf/8R2DqdXPrNvr/7zQYIpn2zDOAtj2Lcbhew=;
	b=heJ/IyC2hjvgjh3ci0jE3snAq92NAYy6jG9AYiF+Jlz9bkele4uw3SEO7oqJKv8XZIjE
	 Op6RnH1LLdZmdpWR0PvsRRIYPnRFXulow14+C2qhU/ZRVg/sPY6vvqbmSVL07cN+zH7eA
	 K0wLqK5az2AWTrRaX/jDbRa4Pq3jQL/Tojy0xTsWpczB+ifSONpdg0jiNvrhQJiRmg0Yb
	 axk2LiExrzxwnMmydeDlZGMTEx6xCuit6GfOSxWWOrw0Jb99LV42rzbd4aA1sJV9jc0uW
	 eFs8SZq1ECVhRGcLULPv0jb325jJ/meGrgUQTOQCcchGG3L4PAT4nJ09+Jknx1J7uxw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090520;
	bh=N1urTIPf/8R2DqdXPrNvr/7zQYIpn2zDOAtj2Lcbhew=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=e3t5US9QFWpLLvbG4VMUKyVp5G2QkiCaZpdR05OCeNrO6Afka5uqVVBigeyajzDzI
	 6O0jU0flRIvxFt7AUvzBeiqsscI4mHZD259R5K7wl6XS6DsR0nwiS2esdSYCQtVDhz
	 LAmomEYYvIyti5bRQq0BXBEmVOQeHY7xzQtjC5rO6jocssSGA1Vjj+WwLxZ8tO2dHg
	 umbvP8P4/XPr4pkTJIjHQKucObOpl3IE3K9jN62iEd+OR72lNThKgsk0d9fGWAT2ao
	 3iFU1l5Ty2Oq6Fc2zyGDp36EPjN1MclSB/LLQxFyb+B2J7xgR6WmKXuJDYnOE9PM74
	 svzfJI07p4CdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D3FF6086A;
	Tue,  1 Dec 2026 02:02:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 86E41D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 78CE34074F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DNaxDw6SW8Eq for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7524A4074C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AHmvV8Yp
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7524A4074C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:54 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-702dedeb70dso6490796eaf.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090513; x=1796695313; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=w9aCTORWZX3c+OMI7CaBbngG8hWc4WbN7Vgtf8YvPZM=;
 b=AHmvV8Yp5ckiDBBB5QEf9SDbuSGcGV8gMndOFeYZv/gejX8+M9Mb2CJRbbsHZj/UOs
 1LRUI7SZBC5Ghe1uXBmL6UGUfU9cvdQVlRaWGd6Q+YtsaECLLcUii5yQdXYP3tKeQqw9
 3TIkCvJIRuRYVe2+1yBfDG3fC0cWeuflJBcD7Xy44SeZvui87K6+ygRecJKgX2tM2VLs
 BtpMAZwzEGe0BKVDuOeSgNTw8ish2AA0Y5QOrhG9gwbE7Uw3a9mwgPcy3qMsETKsGU9w
 NwZ68iZWWb8hCCEVE3V+txXkrhWh8vFDQ4J496zelpYd2cyJXNJuaGTVTmhNZ9jaO+20
 QDiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090513; x=1796695313;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w9aCTORWZX3c+OMI7CaBbngG8hWc4WbN7Vgtf8YvPZM=;
 b=abOAaNGYd3u6qSYKWsIIv1/xdIwPjh5b79IumZq53MHAzeqBhSODRkxm+Gx1k0J7Hi
 +7q9nb8xUYoDcDqUYmOXbdU0GhlrKdtbEKDXqxxbAnx8Nyb0JapiRG9B/dToKYyFCYT7
 PI19YT3LVC/ByFqQ3XndaDJxSXQE9g6e959X3HMdQvpois50YPkmubr1jv9qWB786kSX
 tg9BAGQcR6o5yFBulUxRND0QFS+nPiVqYE0kh6H+/I/0J2Xf3ooZJ/BgztumSvlGwjRI
 1cl8Yz7jEI4nzpuMMOg7IVROYoE/hy97CSLvI5Lhksk9kYKXo/rdxdCu5qcTQQfCCymS
 zcUg==
X-Gm-Message-State: APuU4Z841bqPw17Iz2YxvCJzARU8/z3gFGu31XPyAIkjurclpy3EVMx3
 BeAj0NKo/e+nd4p53bEYhs8jvT2gEWLW63vG6dPoDmBSGoVBUNQaBBmU0c8ZfJtT
X-Gm-Gg: AZFdTZfZVCzx6pk4dpHxuIlJUaO0jw0obQtLCaAW5XVVov8pdUCGG1Gezfy+m8qaYJy
 3XIJ9QcxIRfDpdEOVlzmlaK0vVLyliSyeG+tJUbouXsJ+GcGwjiCuH7KwWIpo6CzdCYTtUseOqj
 +jWmGvjR4IwmL/2923xavOZlKHURXBNySzrL6DsCLuppOkNPxxRDcLqFNWpGa1+xaQ8Ulzhewyp
 M1uP5+wgPYnW/C2KbMe9dfVKi61CMktiG4vEKvwkIz56e0thLGtu95SBVyJqTAOmYSO1DLi7vrH
 wAudJ7sjvO5b1TsXHvdhvJ2F23hOzssNWsP24NvHhizOHSvEAv3a+bt38P5OBmz4hXn8YNNMyQY
 xBjBRiGVYram/7qpOJ37tfPMNTfi6VqNWAVztZvOxhQ339HYIqQGPhenAU4LfqFsxXTpQbhKyku
 cDvXLWbtOHji1rjZwpaum7Cb7hVj8LZZH3ccSnVLV2HReNGVxieHN2uSPLSE/CecKFAeY09QEBg
 N1XcXr1nKIBAqzHNRLVxVb5UlfrTBBFK8lRHe2M4kev65dhBqN8MZi0DLUi7W8xfLcmGh/f0pvE
 2Ev0Y1D9lutk3uuLckTmeSRLuLCYhTbxh8NXI2lrPOZALCFfKHdwdmc6jc4Anr3NrjbFgGLgrFT
 NNQueyZMSGOB/fCC5wdlETEyEas/hVfGLywyj+fL924xkLtmSlo0Uf4GTFxyZud/PSSLZamfgBe
 VOY/d8Cf01BUgN+u0BdZZC0ZEem/rfPUe88mqvZDzLYkivNNh4OU9n2fo0QCgZk8BeZKHVaP9PX
 Mzq
X-Received: by 2002:a05:6820:a006:b0:71a:fb85:d063 with SMTP id
 006d021491bc7-71b395983cemr23857041eaf.80.1796090513211; 
 Mon, 30 Nov 2026 18:01:53 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:47 -0700
Message-ID: <20261201020116.1873731-22-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-httpx: bump to version 0.29.0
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-httpx/python-httpx.hash | 4 ++--
 package/python-httpx/python-httpx.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-httpx/python-httpx.hash b/package/python-httpx/python-httpx.hash
index b2609c9b5c..dca39f7a89 100644
--- a/package/python-httpx/python-httpx.hash
+++ b/package/python-httpx/python-httpx.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/httpx/json
-md5  774cf32b9cd94a44189fbe5871026664  httpx-0.28.1.tar.gz
-sha256  75e98c5f16b0f35b567856f597f06ff2270a374470a5c2392242528e3e3e42fc  httpx-0.28.1.tar.gz
+md5  fd11dfa70c0a15bd1bb6a40af706cab0  httpx-0.29.0.tar.gz
+sha256  700928ee6c1f4213795e67c47eba8f8553639069fea89199f71d654e38edc593  httpx-0.29.0.tar.gz
 # Locally computed sha256 checksums
 sha256  4ec59d544f12b5f539a3a716fd321ac58ccd8030b465221f2c880200cdf28d8d  LICENSE.md
diff --git a/package/python-httpx/python-httpx.mk b/package/python-httpx/python-httpx.mk
index aef46a33bf..f9b014b79a 100644
--- a/package/python-httpx/python-httpx.mk
+++ b/package/python-httpx/python-httpx.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_HTTPX_VERSION = 0.28.1
+PYTHON_HTTPX_VERSION = 0.29.0
 PYTHON_HTTPX_SOURCE = httpx-$(PYTHON_HTTPX_VERSION).tar.gz
-PYTHON_HTTPX_SITE = https://files.pythonhosted.org/packages/b1/df/48c586a5fe32a0f01324ee087459e112ebb7224f646c0b5023f5e79e9956
+PYTHON_HTTPX_SITE = https://files.pythonhosted.org/packages/9a/d5/b4d2c4d397b7c0222635cd069098f232fb5cba31f6749e77b339e263b52c
 PYTHON_HTTPX_SETUP_TYPE = hatch
 PYTHON_HTTPX_LICENSE = BSD-3-Clause
 PYTHON_HTTPX_LICENSE_FILES = LICENSE.md
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
