Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC7F606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=O+MRYlkw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JO9nTPJ0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0725C60A37;
	Tue,  1 Dec 2026 14:14:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0jv7qfFGo7_W; Tue,  1 Dec 2026 14:14:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 11EE960906
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796134444;
	b=g3WAA3iKrB9ibxXTmajucnWIBBVH1aU7bUAg8NR1MuJEf15oUTBXteidnpuXkg9zpLkk
	 9zkjWadpoxudj36BRjB9oreQJQ9hkaIDL8A/5Bxw58hm+DXar5jm0BHmuURJjS5ZP5Ztn
	 Z0dG1J3xlVYvTMGke51Btbx7ZiaiRzObp61lBZPj6/ubfweUGUrqErQs58NsYW3rLLl4W
	 CopQ7CI0jhIK8dOSE3RcrtnLcWcD7d9fRAF/FxinGUujqnBhBBHrQfhnZa3wuNSHWUxDO
	 nHxnh7RMkMToiC+BBMzhX0NtnGJ15t9SWn+kkxA4KwrmBwPQLEmWRLl/wZ7AX5AHgSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796134444;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=hXgN6dsh8aKMxjkLMurye2r9UR2IIsfwYpNswFyQzcA=;
	b=JB76JcKWe094n1MG6la898hbKIGBSmhPhDZMc8fHVQUis8x5Js2YZb5HImpTx0XX5VFi
	 isTDuY608n7hgMFzC/6GOEhRtqvK//+Itjh7VZ5+pnxr3ShvVCtsnqIzn1PVYifmgJjZC
	 73QLHlUxMx7uJLuzzltgTYQzbjLIf9MS1k4d584kSu7IZ1CtkBs7TtbLDyeZVz9dtbPhs
	 FoQVAtIlrzxyCt4odDSzO8rgXRHI0Sm/Mt23u40jA+LZ+6lsH6Gv0CLiaJ/xS8SAnU31J
	 79nGi7fgaHm1HZrCBZRF7+zjQZ6zkHX+FF03iBcDq8evyFk5mMwdm81zI3Poy61X4nQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796134444;
	bh=hXgN6dsh8aKMxjkLMurye2r9UR2IIsfwYpNswFyQzcA=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=O+MRYlkw936hAULLOiNOv7e2Nqm2dtQppMRnJiZ2gPjg9pyqFibd/rvZNeTCATZUX
	 3YtGHal3WnmiBE07W73soNy0lU6AwSpc4IbjCxFOuploNkwlkFSHj+GSXcjdruV6Su
	 iYfYOBLN90+OzFDlqQ7ye+hjCCmr8vWHCtbKakKzuyNw3tLEzeFk41RULLDKBg3Z82
	 GsWXGvDfG5rAEuOaPnUilqZsWSU3qS6juf0K4nymvDLCGYOxm8ByTI8NZpvWUJ4Aug
	 vN410rkZHGsZwL7F8agxyvkus5nFL+zPch2lnX4homOflBLTvLM0cse9PiL6kt3crs
	 hLXqwFhM/1zkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 11EE960906;
	Tue,  1 Dec 2026 14:14:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 26F5C2BD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:14:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2467C4073F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:14:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LV3GYM_9pTXJ for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:14:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 245E640728
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::134"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::134; helo=mail-lf1-x134.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=JO9nTPJ0
Received: from mail-lf1-x134.google.com (mail-lf1-x134.google.com
 [IPv6:2a00:1450:4864:20::134])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 245E640728
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:14:00 +0000 (UTC)
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-5c14a204305so7939088e87.3
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796134439; x=1796739239; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RgOzdxGWb1qOXnELBI3EZ/JJCzw1Hd49tS6nM8/kP8c=;
 b=JO9nTPJ0Q8DpLVYoauX1iF4TTt0jcoC+VqO/9VKEnDFSAxS8WYAZ+IaBSN82imTOOC
 FZkVLZHOD4qbGQpw1siGRmjJNoG6M7jVIJNmgbovgB+SmjMP7IpLkyN1HQZrfkhVnBE5
 o8gCn8L0JDCCulKGkHA8ATarg3sgjDK2dS4aLe2Rtvj5EbOIt032JmQFv15nReAz1Uo0
 PqnA/6kEfrVS1SLej5AjhliDA9jDi1pcJJ9Yr7BzL6ft/1wS9Tn3100R/Tz5Xq20uPSu
 iUvfOaaSLO4U96W3RTFlut2B15OF1prIHLpcsOWXJACKutOpgjQtaCkcEe3feIcUH49b
 ZXyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134439; x=1796739239;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RgOzdxGWb1qOXnELBI3EZ/JJCzw1Hd49tS6nM8/kP8c=;
 b=f+eyCMazuHaBKmWCSfTGg0jCcWTABYhmIUr1y+K0VSuuxfnyM3J5qUe2MaUG7WEj4W
 u2uAkbYYILzg2OobNfys2QpgrNGE3OvB5zEGlUFTf+/6qTirC/L7nJqrKl8kQDgXe4sR
 s/+HAtsfv+ZdN1qco958KB/hTTKoM3BwG3GANDHvGk25waKhac/GiS161qEH0OX0EcbY
 cz+ELcaQRF6J8s0Tjzkxa1iw+3/Q7qga9lIEZ9XabJhZdZk57CJpP4/Q0HujcsBlaX+n
 Sig90eQ5woYBgmGQRk2090eHsXSWhTfqR04IP0xggJu+FzrhfRII29sK3jQndVs/NT/j
 x4+Q==
X-Gm-Message-State: APuU4Z/7FyEzHaM85wJmloHcdLNa9JeYNnTTm36Z13SvpzW7hHA5qiXp
 QUjyIEYFje0WVnIu+V0wxI+NwJZyc8jw7uNbCf0K5Ul9alZrJtLIY2VF0GedkA==
X-Gm-Gg: AZFdTZes7XkN+FZCjKSiMYfcAPXkxsfDNEuKRAnN9LI62pbCuYc2FJoUDi92VPI+5zO
 ycp9pXpBGXSR/tYbV/uhm+ym4SdgIVXFpWl2IAkiuAsTeCq6X7wugT497tJx99WYK9SRsKMnEVE
 qkQ5lCYkzl6DEqMRKer/+s7Ew5HQQe5lAlV/ycKV6q7lgtsD4pmHsj+tNF3C1Ok/C6GptBgIb69
 WZIYFHmep/wYsT5216CivUxkOaINCBcs5jM1ng3ouu+QJ5da8vfyICQvAupJH7LLzA6sqXSGwla
 iNgAz0Cf2vPiZinpQDWo4wPS/rPU+N9o2cxf1GXeAGUAhmhhynLsSM/pCQ8S/35CQon7HhxQ12d
 +E2F2EEzAkD8OjCEa4NMq7l/Uo75qEtprmCRV24cR8ZzCGgv/YAzyrF7hMZle4nOcFDQlSZ0FmS
 PN+Uff5zalvThj/dH05BkepWmQLms4wpjDcIycBtivvPb/H6w1ZG5w7lEIqLkb2rxSa1GgV5ov1
 Bhfm/Xpfbl59U1aB6DnIj1TquzEOVc1QES97KD9qHmNMIZQBm3A/GrW2i/kEneqFxu3hXzwGzFl
 jxvLiqdpVY9M6FgB8poU5j53D6HJozpTrZUcJLYRffaOwQi7F/IqbYc2ZlD2vzlF4rmeoqu7aFW
 icwWq7AXK3j1jmKFJobLLR9fw1ryUFGavoVwwiy1YYE+cDKOZEnAIE/PeEthzqMSGJ1mFHjDWUx
 Z9lW6pGnV1zh6Q6GRUKuTTOryRdUwluaMJscbN0JA3gL8+c0k=
X-Received: by 2002:a05:6512:6890:10b0:5c3:24fb:f729 with SMTP id
 2adb3069b0e04-5c324fbf9d5mr3977910e87.36.1796134438750; 
 Tue, 01 Dec 2026 06:13:58 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd017803sm8833069e87.38.2026.12.01.06.13.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:13:58 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:13:35 +0100
Message-ID: <20261201141345.546588-5-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201141345.546588-1-roykollensvendsen@gmail.com>
References: <20261201141345.546588-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 4/7] package/qt6/qt6quick3d: select
 qt6base-concurrent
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

qt6quick3d links Qt::Concurrent in its Quick3DRuntimeRender module, but
BR2_PACKAGE_QT6BASE_CONCURRENT was not selected for the target; only
the host variant was. A configuration with qt6quick3d enabled and
qt6base built without the concurrent module fails at configure time:
  Failed to find required Qt component "Concurrent".
Select the target concurrent module as well.
The missing concurrent select exists since the package was added (36925cb53d).

Fixes: 36925cb53d9e13d63089c84cc027b08c79a1f8e9 ("package/qt6/qt6quick3d: new package")

Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
---
 package/qt6/qt6quick3d/Config.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/qt6/qt6quick3d/Config.in b/package/qt6/qt6quick3d/Config.in
index 3ec267734f..7ba07f0c54 100644
--- a/package/qt6/qt6quick3d/Config.in
+++ b/package/qt6/qt6quick3d/Config.in
@@ -3,6 +3,7 @@ config BR2_PACKAGE_QT6QUICK3D
 	select BR2_PACKAGE_HOST_QT6BASE_CONCURRENT # Host Quick3DRuntimeRender
 	select BR2_PACKAGE_HOST_QT6BASE_GUI
 	select BR2_PACKAGE_HOST_QT6BASE_WIDGETS
+	select BR2_PACKAGE_QT6BASE_CONCURRENT # Quick3DRuntimeRender
 	select BR2_PACKAGE_QT6DECLARATIVE
 	select BR2_PACKAGE_QT6DECLARATIVE_QUICK
 	help
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
