Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3E2606A32D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 11:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OT6DqV/v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=LTdVKH/f
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D81E80D82;
	Tue,  8 Dec 2026 11:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nrYXJzAd4-3g; Tue,  8 Dec 2026 11:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D28D280D7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796727854;
	b=VIYZQpP4tXamLCvPd4JzqV0hPCXL6q6xiXGWKMf4rQPwpMwr53t3sCUgSrC0pG8YF49M
	 NJvWDUZ4ys2wOijWLDr/PAi3wItdeJJa6DOyq3FQ1sRolAQqUcnTyoOY/5x+jMkHYa1R8
	 Y/stlpU+nKAxlKpNFjSMhKxwOxGRd0jlrKfvCx21ePG3M93E1LHIoWOq40+ACvWGEXbiA
	 1+ARG0k+v9lI+ohrDCJtaWTisTIqQQzX9eNtLBpRk8XHeYre6iX+Fizxw0qgaI56KJlMK
	 yWa1Bh4raB9LSbOWJNBAJdyEkgoCQ3nlE2w4RuHaslbT6XIgx4WtGhlcs0DHnxa8c3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796727854;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Eg60PQCm9m8RZhqqfiuhyelw2BMNz1H3Ao1DZzdsQAk=;
	b=C4TEhOTStZgQofRVnHEP1lnqjtnVN2bt6O5v5NaiadALZJiBOqS7bsQMkbJoQu8D9N+Q
	 7xJQrS9cLhymBU6uocZ6FAWA4xe23OufX6xwsmzHZux6NsroGm4goZCx12Y3Fd3j6gU84
	 KjLZsixgrvMuUxZ11B3r4Z+IaF8wYZNHl6nDne5mWl+TrrvBEQbYqaqjlP1kAF2NelOA+
	 Oeu47XqrbVVbKy6PR7Fn0UgyT2dCRUqne84+RqqUDoYE1KF0hRQsrcZNN+J1g/qMuZQ/T
	 Y5FQKk2eX9coBroMriubpGJPogjNm55Wh2vrEd/roT+4pJWl1w5gkOinll9vc/Vn+NA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796727854;
	bh=Eg60PQCm9m8RZhqqfiuhyelw2BMNz1H3Ao1DZzdsQAk=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OT6DqV/vSgVBHBnSSo55xREdJpFvt3HTzE3JbK/z/TKkRAhXK6kbx1TZHlbLt9kjG
	 KovJbCR5R9ewg1mtByQyiDPKZxQI5gx4jIbTn2TYiiL3MBYf5SQOJ7bjIuOVfvjTCX
	 jirDc1Xe0JPMUsd0WcXKt8yV0txXCAwL9BDrtNLSax9/Ecovs2Nz5AjjUzWnz/bh9e
	 ySYt2x13S/OGBTG3YVfhPgyh1ckqWPR8mEnUMdZ6lZ83dHvz1MkxesGFgK4tU92qyq
	 vOIsRxtnrn2cofB9opfpVL2SCOTXA93aIjWV7HPEqk0LAhmnGPW26Eud1jX5uhbgX2
	 pU1j3DTJ8c9cA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D28D280D7D;
	Tue,  8 Dec 2026 11:04:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DA59F18CC
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 11:04:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BED20605E7
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 11:04:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sEeOjM8bdp_l for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 11:04:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8ED30605E3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LTdVKH/f
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8ED30605E3
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 11:04:10 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c52748f6330so501958966b.1
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 03:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796727849; x=1797332649; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+n/9yI56lFkl6Uhemaf71tHbZamjaiQSFzCGuOpWMsU=;
 b=LTdVKH/fuBUM8Ykc3YGHo7BkGHXJBDuKl4qTNwyqg3ZcUfxBvy7EA5IsByZ4pwu9AP
 bOuS6fi3Zv1QECIsM6SdIDh1pzMnqTEe7liOqyO06lMXG0TpliEKRQOr1mYXlcsCN9am
 LFkun+XgPQwtX2RerkgiAeCpa5ipsgou6s8eARmmEUCrxK8malS+zxtt6F/ivf/4serA
 S2rqZ4wzFiydExeL0uqIJDE1pYxlqYh3Cp7Cs2NvTWYEmy8hTDDK2soXmH45LL4eeMqV
 i6cM/ky76QabPA0KFWul2G7SaNsMYw3DzFpE2SqoHx2/s0fL62UNiZNVZmhPsKRvP0Tq
 dEsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727849; x=1797332649;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+n/9yI56lFkl6Uhemaf71tHbZamjaiQSFzCGuOpWMsU=;
 b=kHAIHEOt7Au9Z537wDQ6XwvWDi71wEpyz4OmwulYdYHHl07QNweLBnkLgMxq5zgxAH
 30Ek0O9vEqYRCitFpCz5lbYWRvfZgXW5dzS5YvpaO8AOioJcZhdF2wF0Tnz9Wzx6FwJd
 E+FpkuOA+BqbqOOOsNsBL+Rxa282uyej8c5igA72L4NwSkreYZ0zgH5FqGQ6+ediJ8ys
 ieJAgeZMDXCTouzbs+W1M4Qpz/4Uz+7vug0ywJmCJaJL8x/4sb8Df6CM0GQC1FqToT5p
 dy/XDhNGc/I4ys+lLFVf14MaeD5NtFQTuof2l5tHNUDJjvCziK54wZkhITJ1QxEhO1jZ
 hz7g==
X-Gm-Message-State: AB4q+uEyaOG4ukBqUBIK28uB5TZZUR4p31LLlki0FB2XkUIn78aZJDJX
 nlhYa6uDVPjebqqP1DVPmzLf/5Wfh/Zq1+7zSmszeZrhdqS8w8hfXMwetrQiGQ==
X-Gm-Gg: AZFdTZdZKL5Xhq9ytuRo1FSH9t2/mAEUfwkkzLWwk3aKpZGQNiVRnbRCcGeLddWgMbC
 YK2fYzHYnpre/C/AWbDeKUM7PKydxj0lvTjbYkbNMvH2ii/cD90piPwmSC9Ht+m0dd3kBzZ7wnb
 euvVjKP/cugKSeirBIJ8OdDYKb8ZF8BHyjvlHfzHbOeHVOfEqADfQ5j0IhgrXj8tW57g2IXWxf1
 vnNQDl70QAZZqhclg0sbheE1TA2k/jsoHPKRWiloIP9m5OqKKajLTMAP482BCjCOk568NPAfuN/
 L5lp/MmciIza+8O45dXPEItzY5JIS7Qqk9adFBGYCyHpMKADu5YSzXWBQ5FbeZ3rJNmeU1GmH3M
 5P/pvG6K+frHnXxa0Dha5EIBDADlB3j2CPJdBLPgg3S8fJDNFfc95xT9WtN26+ZVdg+JdZCxWI2
 JYSzE53xA9n7/WC9A6P7oDxqzzT0xA0ObShodlPtsbUbyV5BAPsIRS4evZJo8l8KT4J6WE5vms9
 cizff2S5PuRj1YcdvGbUmc4xQHPSsghstZ7/B6BNGspzC8iRv8TFxWcro8bWG5fZWb1qC7eCF/m
 TEDPzQ2xZzvRBEUS00OHyjLgPUJujZkjiKLkhigptMzvCHe1wY+8RpRwalHw3P419iY2hdZzZvE
 rymlCuSmL
X-Received: by 2002:a17:907:e98a:b0:c29:5172:6151 with SMTP id
 a640c23a62f3a-c52624d279cmr766877066b.45.1796727848816; 
 Tue, 08 Dec 2026 03:04:08 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b2b91a1sm513772966b.8.2026.12.08.03.04.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:04:08 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 12:04:05 +0100
Message-Id: <20261208110405.2367818-2-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208110405.2367818-1-yegorslists@googlemail.com>
References: <20261208110405.2367818-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/usb_modeswitch_data: bump to
 version 20261111
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Also fix the stale tarball name in the md5 line of the hash file, and
point its comment to the versions file the md5 sums are taken from.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/usb_modeswitch_data/usb_modeswitch_data.hash | 6 +++---
 package/usb_modeswitch_data/usb_modeswitch_data.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/usb_modeswitch_data/usb_modeswitch_data.hash b/package/usb_modeswitch_data/usb_modeswitch_data.hash
index 5175f3ede5..d6f13fcd1e 100644
--- a/package/usb_modeswitch_data/usb_modeswitch_data.hash
+++ b/package/usb_modeswitch_data/usb_modeswitch_data.hash
@@ -1,5 +1,5 @@
-# From http://www.draisberghof.de/usb_modeswitch/
-md5  4f91387d0f5e9c2e49cae82b0c9afedc  usb-modeswitch-data-20191128.tar.bz2
+# From https://www.draisberghof.de/usb_modeswitch/usb-modeswitch-versions.xml
+md5  462e649d4e8ca171499e6ed379c02c19  usb-modeswitch-data-20261111.tar.bz2
 # Locally calculated
-sha256  0bb12d64aee5e467c31af61a53fb828ff7aa59c54a82ca85eeede4c5690bfa66  usb-modeswitch-data-20251207.tar.bz2
+sha256  221507574da7d11debdba94e40cf164b59fb8b19be1a3ecbec76e348b7a4fa73  usb-modeswitch-data-20261111.tar.bz2
 sha256  32b1062f7da84967e7019d01ab805935caa7ab7321a7ced0e30ebe75e5df1670  COPYING
diff --git a/package/usb_modeswitch_data/usb_modeswitch_data.mk b/package/usb_modeswitch_data/usb_modeswitch_data.mk
index 6d9997131e..40a9fe5fe3 100644
--- a/package/usb_modeswitch_data/usb_modeswitch_data.mk
+++ b/package/usb_modeswitch_data/usb_modeswitch_data.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-USB_MODESWITCH_DATA_VERSION = 20251207
+USB_MODESWITCH_DATA_VERSION = 20261111
 USB_MODESWITCH_DATA_SOURCE = usb-modeswitch-data-$(USB_MODESWITCH_DATA_VERSION).tar.bz2
 USB_MODESWITCH_DATA_SITE = http://www.draisberghof.de/usb_modeswitch
 USB_MODESWITCH_DATA_DEPENDENCIES = usb_modeswitch
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
