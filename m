Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E23E8606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 07:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iIOMrqMV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVdDkY/s
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B0EEC60ABC;
	Tue,  1 Dec 2026 07:40:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id emYZ2ikbh1rM; Tue,  1 Dec 2026 07:40:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D7CA7608C6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796110829;
	b=Us+rEEvSMinx1YGxxOZJmIkEc+M1KRhm8aXNyRRGREmAp6fD3DvParNPPFUW2y7ExVY9
	 nFSptnJnRZOPp8Q8gOSBrzXlnNIR02c5YW1XTP05TIQWPNQ1DzUhVHMCKrIPHorRiYS1G
	 XOLX58LzDvSqq0tXdDuNM06iYtDhCaJdR87R2wZkQHiN3nGDfUq40tuqiFZPnbTB8or1K
	 hegtQ24cVbJ/MsR2FfTCmeUBjKOuXhOe9BMchYovwgv7Dhx0KVFe2O5PS5CSu9LZB1z4Z
	 4iHbxi6al2iXbQZljjXfxqhpt+kPJj1hVLJd6z4ITG6kynjjS+vySi3ZlwYbX85OStA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796110829;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=EPN5qb1LY7FvrYfVY8+1/9PKq3NllbUebN9PywtIEHM=;
	b=d2sA18YtGvfkyU97t1KilUeIPk/oleIazDTdgm8OXkvk5d5QSfhER5i/C0dHDlWOJgtx
	 41oCddtrY0qwAUhG3oARgpUSEmj6BGqqqfn2VevXw9mV4uuIxChkO0N/Maffl9yz2MLyI
	 RsrdT003F2MZhOjiS2fmn8S54wiGg2twXEalSlMRuZHHMW88Fn896MmrYJa0glTiIc9js
	 Va2JwDF9Z29Qz7lsLzgT1px4pmStSnzzlsALBhxBW9fiqwzQQ76gdLi9IVsfutnO8VtiF
	 zJKEHcAKO4gxG3F0lPXAnwhBfM/rbfuAam8tH0S/KOMUmF6H8wNNfVrkBq4R0WkpA+w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mVdDkY/s";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796110828;
	bh=EPN5qb1LY7FvrYfVY8+1/9PKq3NllbUebN9PywtIEHM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=iIOMrqMVNJvbeskIrwsfmkxPaI0e3WplOTcRNULn9nKuugsazbaNpnZ712HOUrCGf
	 mK0DyFCh6DwKXh4ucffemSLS3adbsqOujqN5IDxP8I1KxUQ9vqzo1zpLmWMLezJY8p
	 EVwvY5zKDwE6kGPfzKq2DaPf6quYb3DYLdDGh1OqOmrB41qo8LlrsszhP0X1+XCW5W
	 t/na0WIhHA592oU4HZc3WbSqQA0syQUy9UoxhzGI7RhoelvDFU1hze+UF1Uv1pknL/
	 icCyphdLqIDNp+psujvrFOR0u4qXEurfCmxmRquBH9eN/PKHXc3KqbPu6axpSJiZTv
	 v4WNvoZzM5e8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D7CA7608C6;
	Tue,  1 Dec 2026 07:40:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 755CF373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5802960837
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jNWtRCUk6kVR for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 07:40:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4B518608C6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::131"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::131; helo=mail-lf1-x131.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=mVdDkY/s
Received: from mail-lf1-x131.google.com (mail-lf1-x131.google.com
 [IPv6:2a00:1450:4864:20::131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4B518608C6
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:25 +0000 (UTC)
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-5c148d4dbfbso9484424e87.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 23:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796110824; x=1796715624; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iOwLumCYcXiDnv+Mkps9zjikx4Q62b/jQYowTIraAI4=;
 b=mVdDkY/s0gWJx2WZffiE2yl+Zr66WWJPufvdPT5fsU5MaHa+Bhky5E4zhTYeOQ269i
 IKpsOtpf+LdQcyACIbKdFuslyZUeiluhH3W+QMwgiA8VWb0I2QiQ6J1QXZg7BS/p6n1E
 Lwnchd5N8Rebk/HAafY3eiKHlviMtlpwPUds6j14rES003+vgbQT5MI/yzy5UiIi52aY
 5gZj+u/N/TIte3tKwgrtqIH+qnX7H69pXFIdl9n11URiN+MkvaySO1LLDDjPlh0cxwMF
 nO6Kjq8k4rSVehnl0Afz/70b939n3TvflKfIjrtjM7P6vzEdH7fNF9De3Jo6ton6ZLmq
 R4gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796110824; x=1796715624;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iOwLumCYcXiDnv+Mkps9zjikx4Q62b/jQYowTIraAI4=;
 b=Cn4jA9xx0AnubCb3Si6OOH11rWU8mBo4FAq3S3NNtL5m70wHoVIOKL3MLvWUYY7NCn
 xV1t41PocSYSzqKK53VxsL17byEzB6xXvqd/p8R6DvzZ3+vDxebeyXv2YIb9HQds8a8S
 SNTm21EYNmiT4qVgaHpx9HjNVwszJmouKIhCy9MkR6GoUrmKcYDEZErAGcjQ5195WQVa
 cl1l6jFjGpTvj+olSiXGqQhVwhF/FS7Aqq9G6hgp59HCfn0kFAyfh2DsxAuJ02Wzm6CX
 Zt1jbGXRnzCjUDTL8FqiUgIO4sB/RRJ5Tlb9uSTQ5eWosa1qhhucPRRS6THtPfMQvJyA
 Ln2A==
X-Gm-Message-State: APuU4Z8E2TTlImee3cu9pGkakfyJa/SFjd9IqDSh1QamQvNVNeB7I1PO
 2XS1yiI3ypXxRf8D7KFoTi/tpT+92esazGzo8/BMLlsEnDj6IajYZqq4xX7BsA==
X-Gm-Gg: AZFdTZdofiyyNnW5MtzKmLLk2vjgFd1EVEOw+8cJW/C/c2Bkw6R/LvdAZxsy5YHh4VU
 NWUz4hqRbm9o0uOADRFn0Y1ezm7qAdz8w+raHFo9krxdcm0ylRwL3i8O3a+oAvheXUs6qHKWxAe
 PCHNB+DER6Za5KojVLQGRdul+9VSnMl+E7VUq0jGsx4HN2qWAoqghD1ucIB8pcpcTmzMvIYkljo
 X4lkH1A1oxJSecRtRuv6FqGLSyB3hwFbb/HMWWJMPeiYuAw92oAOU8l6pFFeXVQ5/B12rsQQYLH
 xCtefgoJxZYzPPJvbRFTn6BcX2r0wArm3MVJ1WxnfRRycT0/vO34jaB1xnYHhsJgdUbPFlYlTJd
 B2HxB/Pj5fSwW2LvByHZvj000CIBypvmqNpogOeLr2ZU7FXnCsVJIJL2zDdQIeTjoolal41Tzvl
 SLJv04BiJ2TrBNDI/ZjCIG1WG3fxAAU2Xtj6eRJobVRiLwmtqbXuWo9u3g38BlikEYr2m6ZlW9e
 j8KL8IhEfaxASHf98spNnQxJ0x1tcOwjQE9CgOdns367RfsFj5DC2/4Lgr13kYudc+DPjxu4Yvi
 YhGeZmfJ0t6B+hhFgiSHF8/hmSwg9R3wMRGiOHcUihXQXgok+F7hN1hSDNUuwVqNkeumjuTzcLN
 b5hNBuAguyhywRJERqojNvahT+1ZQr77j8nujZOYCYUedtyBz30Px16SqwhGLVJnYBfnJ4DoGS3
 voWaRewOn8MhWxDGy2XPFN1Zh4HErsNGRMlRWYOUC5P6zphws=
X-Received: by 2002:a05:6512:398e:b0:5c3:549c:82f6 with SMTP id
 2adb3069b0e04-5c3549c83ffmr2421255e87.34.1796110823850; 
 Mon, 30 Nov 2026 23:40:23 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff993csm8936834e87.23.2026.11.30.23.40.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 23:40:23 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 08:39:51 +0100
Message-ID: <20261201073958.4044178-4-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201073958.4044178-1-roykollensvendsen@gmail.com>
References: <20261201073958.4044178-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 4/6] package/qt6/qt6opcua: add host dependencies
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Baxiche Su <baxiche@gmail.com>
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

The host variant of qt6opcua has no declared dependencies, so
host-qt6base is not built first and the configure falls back to the
system Qt installation (if any), failing with a version mismatch:

  Could not find a configuration file for package "Qt6" that is
  compatible with requested version "6.12.1".
  The following configuration files were considered but not accepted:
    /usr/lib/cmake/Qt6/Qt6Config.cmake, version: 6.11.2

Declare the host dependency, like the other qt6 packages do.

The host build has been broken since the package was added (7d9ada3c7c).
Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
---
 package/qt6/qt6opcua/qt6opcua.mk | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/package/qt6/qt6opcua/qt6opcua.mk b/package/qt6/qt6opcua/qt6opcua.mk
index 28771ba8a5..714e50c0b6 100644
--- a/package/qt6/qt6opcua/qt6opcua.mk
+++ b/package/qt6/qt6opcua/qt6opcua.mk
@@ -36,5 +36,8 @@ ifeq ($(BR2_PACKAGE_OPENSSL),y)
 QT6OPCUA_DEPENDENCIES += openssl
 endif
 
+HOST_QT6OPCUA_DEPENDENCIES = \
+	host-qt6base
+
 $(eval $(cmake-package))
 $(eval $(host-cmake-package))
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
