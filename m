Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B17606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 13:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ckJjM+1g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRlGCmgd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0616280C70;
	Sat, 26 Dec 2026 13:46:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P3-VTUzNb_zT; Sat, 26 Dec 2026 13:46:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 29C1080C17
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798292765;
	b=be61Zf8iqmESZv31W9iy9GHVKuMmM/Zg+XRO1POjIv/U3iWOBehlXsKOl4joSWYb7o6q
	 EYf9fo8uQWvvmZW0C86/eW+AAK4659iP9vKc4pIs/xD7zo2KI7ilg2aVjaGlC1LdqLrP4
	 QpoEHw3OyIdUUGp3D/iB2aK/NRx/q7itS9kv1i16hdV49GIE823axa5chCoET/lJKm4se
	 jEsVxzrtP7ntrhrBFqn0OBNzuKmlM8o8ssB8aC3TeugG0OQ63G/6r3R96UQoOqfbwEEcl
	 yCQmroSMmS1w0mVWD4vabASDKJkxJ+TDLLvVTPm4Ht72ox9qKHm7DP0Y9Em4yZZaboA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292765;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=evD8DUAsof76nTFF8CS0SHs7hsKBCm/eFVWHxK0KD0Y=;
	b=qzNQIzGu5+VvKo0DTcVr655bE4Eb7eehutlYeTM5pqtObjuNRDrN4UNws+mQmaRHWo6B
	 Hd4xy/VD5IHBBhHjwPBuFFrUKlnqkqaxJ83kAO/xXMKGx6UurtyMAYoGm+RiZLQM2C2Kl
	 BPKkI94Qd6WneCV4bN1m2pYYLK1KZ/vvGOYsiQohSK6e2dOoXCNW5P5p4Ovbxzbcjdu0H
	 pmL2vZaZNyEV81KqMaWmi9xL64FPku8t3h/M5Zz+OjLSdVcJezLX/yoE67yUhOjb7wxR3
	 RkdwJM7MIWJqbDKP7dzzFqyu+YfyOMPs0ldrZg56qLQs+KBOnj81VUyiz+io7sOOm8Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798292765;
	bh=evD8DUAsof76nTFF8CS0SHs7hsKBCm/eFVWHxK0KD0Y=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ckJjM+1gM4W1NJ/4ucNHpeJ2XAZWDEdEK91jPIN/nHqOPMtx/NreS8R2VaBgdXhFP
	 I2Eicj3JGVwzKkqTEhgVhyRvDGWaO9AucG8tFTUwPNgAkyS27rOERWwHqvZGDu7nM+
	 0wQxiAXXv7fbZ7YcjUgRnkNcCSBSJLg1xn6Ru4AOZm94XMo05H5HNjuOEoSn9e5S+6
	 lBIf5HLLCq51/wjVkxEMVXVNV5OtdxM6Y6yarHFtQve/katD65E8o2464xQD1RC2BY
	 fk/Wh8Mrfw5Dr7e8nepNNXTJNR4Y0uWSJFxGPz0xJ404R2JCYgAPQD4n/95eeCsP0k
	 FS5WeqeoLdHuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29C1080C17;
	Sat, 26 Dec 2026 13:46:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 28156D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:46:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1947D60607
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:46:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AdXdzRKR1zSK for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 13:46:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 221DE60606
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=dRlGCmgd
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 221DE60606
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:46:00 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca7c7so25232465e9.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 05:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798292759; x=1798897559; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=47l+gOp7PrXJ+VfDN5FZHGmyqLRE/UuvszryxR22cHs=;
 b=dRlGCmgdlLVHpQYBz2rS13RDwdcK4cupI0iAKl1j2sMhqm4sNrN+COjdcG/4Y+Fdcy
 olJuHW0kJbR5qp/6dT/083S2T4P5WOSDmrYAPMgtn2u+AQfNxLoLIMfpq8ve7dP26hPw
 +8rm+HZeZ1zYgvXAcQndw4ulLVd7NiDOS61exoRyrhS1d7naOl385TXalwUjWvSW00TX
 WHIbAyCm02J9S8SOjN7XBkWX0esgf4seGZXYHVPzEp0nkQMs3YwLxHCi+BdT9KDj7JD1
 uffGOc5uoVVdohR+iICSR2HCFKDfTB6vuGfuxwqzedz/wjfVNyCbmVecz92R8qziwCsf
 1DUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798292759; x=1798897559;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=47l+gOp7PrXJ+VfDN5FZHGmyqLRE/UuvszryxR22cHs=;
 b=Vgn8xFPPhcDreg8v8n90lXBtRbG9KgkolZP+D3LnmkrJxPEL6tNAJnwngdc+/eoaTt
 2jyxKBvFpo3+CKLb8H8xEX4dryoPHI97SvhLIpAEhYc7Tnc6yvWygBpMLHtnMZMhlQwu
 YQwPOutkqWSoP9YUvC7fg2ZspNWicd5aLtlAjZtkP1gzzQzG6gNhBCgyEQrfBKzxGc/S
 7gfoAohP3gZrx3e2Dn8V1bDyhrblPI53hB1uFwLAYaHsk9e0hxVkla176g0pRZdZjjgd
 65Th+N0WfIs1I5YcgGkFd7oaNVkcRYOki0vZ0As0NWpimQgk8FpAslGTdjLBWtXv0Qh0
 X4gQ==
X-Gm-Message-State: AB4q+uFha2+FkpkY8fWIq7cNmx2IeQv78zUYTY1NYHXauw/eiQtK18OK
 0Gs7Dqort+vJ1eD4vWGWk+q+rMU1sr2h9bvFeQXlUF4SqcIIxbJggLY+uGOC21wr
X-Gm-Gg: AZFdTZeqlZrErTycP7aColry19qcNYUdHN8jjdT6RITXnzSSY5JMBigUItbTmYC9osw
 Ud/VVw0n+eAxLJd3zS5eb7GzinUXAZSjX8C4KOcGFtnngpi2HxRc3470d+gs26lO1koBq3s75pp
 BrtNCTGI58XZxXD//p2TIO3Hd6YXlIXA43FPFGntHTtcNOJsLpbdtyMOVK5pSIXvmuxkZfFveUk
 2s7lLC43F0iEc7APEP1HvtzycEL+xYcs3hr70B9quGHAhMShYFOLDk0/BWhtIxzqUMSiXfaGrYi
 gSpDTVLOb81CEenJvHPXkpP6vXvF6emoNtyATOIm4ljWjHs70Tje3p54CJORxDgJHDsu9qzA282
 kwrTNueipFSUiAxikXABHsDilxFknQZeviTTsefMAsNXgxFzRZIjbthN0hTMwqcBc7TxTSU/7UX
 W7Q+Ghhauep5L9deuFxobs5I7tO16pQeJhGritd+NN3B1CJaIQdGHHN68dwDZ0Skv36ATjhKfEi
 zzbkjNv1vGvCRKNKIdVGZq6/UGOPWAlaQKFVipozmIQ5myCRhzCLPrM4lu+xxHRsMyVRWHs/cts
 6koC/BoWULuVW0N3cv/fDt530Qs33FWt9fPwNHnJAMPn2VIT60iXVI/teLGEPzdbpD7Z0rHi
X-Received: by 2002:a05:600d:2:b0:4bd:c114:f2ba with SMTP id
 5b1f17b1804b1-4bdcf85bcdbmr190535145e9.4.1798292758631; 
 Sat, 26 Dec 2026 05:45:58 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm30479639f8f.33.2026.12.26.05.45.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 05:45:57 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 14:45:54 +0100
Message-ID: <20261226134554.3424071-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226134554.3424071-1-angelo.compagnucci@gmail.com>
References: <20261226134554.3424071-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/libcupsfilters: clarify pdftoppm
 comment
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pdftoppm is only run on the target, like ghostscript and mutool. But it
has no configure option, so it is not in the .mk file. Say it clearly.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 package/libcupsfilters/libcupsfilters.mk | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/package/libcupsfilters/libcupsfilters.mk b/package/libcupsfilters/libcupsfilters.mk
index 1f7ebe84ae..a0f7a5bff3 100644
--- a/package/libcupsfilters/libcupsfilters.mk
+++ b/package/libcupsfilters/libcupsfilters.mk
@@ -68,8 +68,9 @@ else
 LIBCUPSFILTERS_CONF_OPTS += --disable-dbus
 endif
 
-# Ghostscript and mutool are only used at runtime, through their
-# executables, as is Poppler's pdftoppm, always enabled.
+# The ghostscript, mutool and pdftoppm programs are only run on the
+# target, so they are not build dependencies. pdftoppm comes from
+# poppler, and there is no configure option to disable its use.
 ifeq ($(BR2_PACKAGE_GHOSTSCRIPT),y)
 LIBCUPSFILTERS_CONF_OPTS += --enable-ghostscript
 else
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
