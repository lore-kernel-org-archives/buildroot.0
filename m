Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFB5606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NGRMyHm3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lz70SdZ1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7DCAF4073F;
	Tue,  1 Dec 2026 14:14:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ototGPjRk1WZ; Tue,  1 Dec 2026 14:14:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A62AC406E4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796134442;
	b=HdoLzxTVdWwFOgoxuNwsWEAuaGyv1oZk9AZuBmubE2CxGrcnCzOPYDSuT5+rM3KrtlNI
	 NToCfzq2ILBa/pf1mFwP0RSrS+zHinkOoYLSw2mYS657nxabxZ9JjLpyrZhVPVk5Va+zo
	 GlIjgviMNMIhNGX3eJl4WJjT/wB6inmOfuYhFbMNAvtrVX6fpHg6ypH0zyIpz9c36CuW+
	 Ufx2Y7SV+VDAKF2kQiEVeQ/d5NdhmETHg78+KathWQoH3RaUT9NKHMokpMwdBNx6J0KCP
	 vIHP7WpZ1E8Ov4QoQW5oxcvDXdRM0GWC45NwSvLHK/cME5P7xVA2lruZnP7VCkg484w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796134442;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=MxI8w/hpLruLOxHFJu7V8iczzhiXt0MzFvxnKPz/p+I=;
	b=bGlwxWsw5CaVaPCr+Vf/vVkLSvAqfyT9R+deeDT2yyCUm+MuRAQXLoLjVxcr3+djVftg
	 2eXk6FHm98iIgHRIB1UJ8bWbWWFYuHmkD8NlQEmWtJ3VfyeGA+OIixV7LIfaNSnta58x8
	 717NCx1JBb+KOhe2P/eKUP3RDogtmpjZO3OT/9m8q5HJ/btTzhn1pSvJlp6FuEA0c5+Vd
	 ZqI+sKfu3dfbdNjXLBB32aT/XsI9C9KY5KzW6nrGcTaVRNKFKk2W6tDh4wLLeXDkYUwyF
	 EJaKaLCqZ84rU7vJuesLnUt40IY04wAq1V2PYVlrdWKHQgZzM171jFiwlrr9nYJt8fQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796134442;
	bh=MxI8w/hpLruLOxHFJu7V8iczzhiXt0MzFvxnKPz/p+I=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=NGRMyHm3LuAiFU4pGLVGeYmyvuKhPyZXKrrtE5TNGb3mn2UidDHmPm5I+AIssd+5D
	 Yj9yQxCYkvzRL6bbBGxEuKT6Aim55OpNXmZR3T9oYxhF/ba8cgXrwq2SolpGlNF6L3
	 0pnK1K+Lq1qdGYBAs3o9zESfBEkpxIRVtn0z+eCwzzBihZGUuguBAW9PpjQ9k865xQ
	 BH8QI4mligMWORw+vSMzA36pJr1TvnhFq0SqkZcl2kzEc0yQrQYsg5/hOG0icKqjsv
	 rbOfiUtjNDFQzFXPtml2sfO6z5GFcR2yKns5msexxoIDXxuZY98DBefxIQCakLnP8j
	 4urMMrdyMGPLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A62AC406E4;
	Tue,  1 Dec 2026 14:14:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A57B325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:14:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6D71460872
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:14:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8KsHb_EXLbDi for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:13:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 530C76083D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::131"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::131; helo=mail-lf1-x131.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=lz70SdZ1
Received: from mail-lf1-x131.google.com (mail-lf1-x131.google.com
 [IPv6:2a00:1450:4864:20::131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 530C76083D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:13:58 +0000 (UTC)
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-5be4b61fd3dso10807850e87.3
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796134437; x=1796739237; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+ooPQOhIji5JNzDzUK37pIHcWeNmc9prphp/vx0u6Fc=;
 b=lz70SdZ1sl22Yel9euISaUhsiVybKtqIW2pSMYLUhu8CR5hCUvIWqBl6DdXhG7IIqu
 m6KEE9yuLvvzbyHNSksQ2SjJ7KqvWwmNq6KjMMmGeMzXJfl/4enPs10GeM7Z2tXoHrGM
 USnt2KBbUgRl9I6UUEc9z+LridOAfTECxsJwLuVZOdMKe5L9Gbxg2/wQDeUti+quSROg
 U6he2AAicJNPFAIo1dCE1YirRBf1Q+r/37UITm0AnNXA7RQAgZrsCp+2i2maJJxgXGxA
 cYe6BvT9SC7Urn2pL+dayhcH4xHfE0uwdmoU9Pu7SyHKOjGchZSoQOdxmeQINQCs/qg3
 DNRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134437; x=1796739237;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+ooPQOhIji5JNzDzUK37pIHcWeNmc9prphp/vx0u6Fc=;
 b=bu4GClac7lPS0hAQYazjdW4vVLUrbcnuLQhdCW2NzIzMWFlOvcmn5/UOH3d7IhmSmY
 xWczuC/Cibs6o3I4ULj1O06GXIxYwI8e8pMDLO+evZJlTtHZPHtxUtbQdTZhuUT5IB4t
 Za/fAKA8c89OCdYKGkQp61nEB5jFVrAddFWFR+q01Y/urtMSMMgrqpuBLVyzXYiRqpPQ
 rPpFvrOqReogpy6WrS3aGJPGHk70UJtZJyoc/ek6DmMGBjsEUGQ8iNVwN0B7t9hnHB+Q
 29xqaAoLtcsRN2vkntoasKpCEgSEQcB6ml7Sv5v0uAPwOI+b8POAXz+cwJyM7TnMBNXW
 YxSQ==
X-Gm-Message-State: APuU4Z839qIclywYy3ZldSHQWQdtc87MlqX4CDeU94PsWIXC8ZeiC8qn
 OtO5N4OvGUpfxFs46Xit4ZPpOu1Y3beU5BOEBuX2YRyq1aQewTGOCy6YxYcqag==
X-Gm-Gg: AZFdTZfOP232OKaxuz+v642gzKefKWwq0Z3REPilZbsUn2LKZSqQaWkxejYpWEHS7na
 4U8y6W7ZNMCbEZoyfHDX08C2VYTTt5dfdLMO1yqfDSFjNfBNdNjh50VQp+ayQtl/+ucksXkUsto
 YWwtVRkioyfrJia2ABsHgAyLXK6zLBazzuHSbfhKdKfmMtbz2U36KfoaTP3n90btsoYNPtuVsOQ
 SXeiiRY3HpsaIaMsRCjt0V6L7pTFYenKHPgThrv3Vk0kARGNGhhDm0vN2U2MkRPGAQAvceqocfy
 BB+jEzAnBqLzBkq3l4pcC8MqAaIp83Ay2cN2NMwYHJ8Ogbrjgv5XIDNmIpoh76Fe+667rx3x5Du
 zcdS5dhGpXZ+hurC6sHWe19wMmLCgVtgAW9U0hMpusoAHGfFqnQDjac1BwnKSEs7sYdO344lbkI
 GLoC2I7yahExjrFeKNmevLU0R/uHWhVLUspzDeIcpox4l7b1Rg+37/AhO+RSwmlV7VKvgsZ+ai1
 H1SYI27JTd/QCzdr2Qo2sFKkixq7DeY4BLTfCVntok3cQ59GKRFA/C+Ky7HZ2pZEWoLv/yAuoff
 bPxXTvwsrsq8BHmnWsPlbdzgyzzw9Qodp8qTluRxWkmbRBK6y8bADX8cJR58jZG9MD2xvsDk7hy
 v5L/WkRHFNyowal8fxBYKHNbuHdevvyKOi5N8NXKfq7iglyIYnaBXigsFiVHDJgpoB2gJQM9/7W
 sz5KUfofUl3+Bjg1UzbJu7STltUhxfq1aIuUCkr6IF1fB/XTA=
X-Received: by 2002:a05:6512:32c7:b0:5c3:5fb0:8519 with SMTP id
 2adb3069b0e04-5c35fb08739mr1257058e87.27.1796134436784; 
 Tue, 01 Dec 2026 06:13:56 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd017803sm8833069e87.38.2026.12.01.06.13.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:13:56 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:13:34 +0100
Message-ID: <20261201141345.546588-4-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201141345.546588-1-roykollensvendsen@gmail.com>
References: <20261201141345.546588-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 3/7] package/qt6/qt6quick3d: fix host build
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The host variant of qt6quick3d builds the balsam tool that the target
build needs, but the host build was broken:
- it had no declared dependencies, so host-qt6base was not built first
  and the configure fell back to the system Qt installation (if any),
  failing with a version mismatch;
- the shared CONF_OPTS (with -DQT_HOST_PATH=$(HOST_DIR)) leaked into the
  host build, which makes Qt skip building its tools (Qt6::balsam is
  then never produced);
- host-qt6declarative was not a dependency, so Qt::Quick was not
  available when the host build configured, and the whole module was
  skipped ("Skipping the build as the condition TARGET Qt::Quick is
  not met").
Declare the host dependencies and give the host variant its own
CONF_OPTS without QT_HOST_PATH, like the other qt6 packages do.
The host build has been broken since the package was added (36925cb53d).

Fixes: 36925cb53d9e13d63089c84cc027b08c79a1f8e9 ("package/qt6/qt6quick3d: new package")

Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
---
 package/qt6/qt6quick3d/qt6quick3d.mk | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/package/qt6/qt6quick3d/qt6quick3d.mk b/package/qt6/qt6quick3d/qt6quick3d.mk
index cd31388529..550f413348 100644
--- a/package/qt6/qt6quick3d/qt6quick3d.mk
+++ b/package/qt6/qt6quick3d/qt6quick3d.mk
@@ -56,5 +56,15 @@ else
 QT6QUICK3D_CONF_OPTS += -DFEATURE_system_zlib=OFF
 endif
 
+HOST_QT6QUICK3D_DEPENDENCIES = \
+	host-qt6base \
+	host-qt6shadertools \
+	host-qt6declarative
+
+HOST_QT6QUICK3D_CONF_OPTS = \
+	-DBUILD_WITH_PCH=OFF \
+	-DQT_BUILD_EXAMPLES=OFF \
+	-DQT_BUILD_TESTS=OFF
+
 $(eval $(cmake-package))
 $(eval $(host-cmake-package))
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
