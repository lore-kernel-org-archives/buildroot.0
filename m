Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500D9606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 13:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XptfgI3t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6y/5Rxp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 241968103B;
	Tue,  1 Dec 2026 13:07:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5DWo057-rU15; Tue,  1 Dec 2026 13:07:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 476EF81013
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796130465;
	b=GR/JI+PkguWvwASkTjt0aS8kQuxIRQvlvMTkizA37xLPhyP1kSTo1QQBFCgQfe7HlDoh
	 xOibNOhTH3vZFd7PklJqEIOJta4fH8GpSJGDXLFK1JwEXFM67c9QsAVmDPnCBsJgQsiOQ
	 eKvMrQllBwVdIbkM+f1nD3cOjsXX7yXMJjtjJ4eBFO45lJWBAWdV3tKoKh83F8p78091x
	 HneuuwjTqITs5NqHyt1wKKv0TbBwn5IG3GC0EMvK62faAppr4SoEdo2vRg+v4bHkOUUJA
	 j+Hn1KYtQQUnMCpJ1ioCgBlGJeHUu62viNIWpndThlAGWZ/09ydObAj5sRr5TmmYA1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130465;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=YkS35SZpqRXsKmPQjBY4vneEZ61U8bUT5FBuNDCMzLM=;
	b=qovfoC6UBKbWZ2mLKQQOIMdTAYlWChDNni+rUz8HSdkGut3PyE6cvAsn3hCqLYq0zZsO
	 TNKsRElzAetzHLKRqfyj4CXgMzFRzMwpLoVgczicl9kTjKBXgqqy3p2D5MnBi4rQO2VNH
	 vogtokRLvZ4Jp9TCWLlwCqtHoLdJv/QiUoARX1RmpmR802wpT09dgC5j4owzkUkyZSazp
	 g6m2ujs4lO/mLWVzLQfTOgzl2D5wfB5tj9iKXtjj1EQMotnabCB2WD9jG5qYbMA6v2X1E
	 YiAbdTMQqB0+bH2KsxWRM7cqA7Q5D8TuA0El+kb+iBF+ad87SHYPQOU9uzYnTVPnfVg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796130465;
	bh=YkS35SZpqRXsKmPQjBY4vneEZ61U8bUT5FBuNDCMzLM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=XptfgI3td/6YFdAGYztZc7xI6t+2NTMQWkQ07tHbIvtMcOogk0xSJsA6//+9I3JUS
	 saKMlyGEVg3O628FGeiWVCE9204lCWI3Y8aCo1/F0Zu8oUfUp9GAEMH/9a8bhEwvdE
	 nDXwInRufHDXWw1xJh+BEpTPZfLoRe+RwfeIn7bVoTfYLuvoiHcAiSzcLmYcHvyf9u
	 StgWyVQn+YsAYb0xug3YK2fODcQ846w1jOvUDkNWrgwgWoAF+u97iENbehVfZ73e+j
	 sC12ZhN45dF4argLDc7ttc/Et7dAPBcONjvuRSNKaW0XltPEcH9cLGmF7o2IfCDDrA
	 5MPWBnS9wWOgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 476EF81013;
	Tue,  1 Dec 2026 13:07:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 774C2D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5C4F4608DE
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9AtjKXZjkfXA for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 13:07:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 77F47607D0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::232; helo=mail-lj1-x232.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=s6y/5Rxp
Received: from mail-lj1-x232.google.com (mail-lj1-x232.google.com
 [IPv6:2a00:1450:4864:20::232])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 77F47607D0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:40 +0000 (UTC)
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-3ab30b3212aso96665021fa.0
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 05:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130459; x=1796735259; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XaRfSIrvwMLV6M87xdSOYv97y1aKpnu+Gh747hIR/uA=;
 b=s6y/5RxpZulyv3afyrrEy5HTZJoH945ooRtk33ITlf9lsuWIZhSGajRnVAwz6bAzV1
 P8+KMLkydMNvVb1PFa5UrNA6USTO3bP4TZ0jcXGWncBzHbj8LNPOIsvLyEPPmeU0zqq+
 g8NR0yfG5yxx9JMYvvP8EYA3+TeQ+1t5+g4DBSeiNwu0rEHznrJghQXdQNEG06lFVwlL
 hbmcplZoABOSLzJDxVcDcdgiKN4rnHUec+9ak7TvqvcPOocZcB6r3Rs41Codvw85sH3P
 mSs145/o5qImmRokjX25zWvqqvRcJThUFeu9SUHWuq8cpKSt0xaUt+IZ+8N05KIXmFZa
 Q3dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130459; x=1796735259;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XaRfSIrvwMLV6M87xdSOYv97y1aKpnu+Gh747hIR/uA=;
 b=FWXQ64C2Qw4AHwQOhgOlQWLGD3eU/HmqMSjI/GBbrkwbL6JGQvOqG96XF08cm2kJb2
 dCtInr9PW4i7JgyPt46XYkBTipT5XzxsSznsswrQ4IBaWu77toTM4cchLVZEPNKWsdBc
 dc2R/+++NR58nA9yOjQCiCMkzdC9gM7Uip1q4enL6U8RjmDRL0Xo4YyjGpMsIvgUDrZq
 N92P9R7wfPVHXVHY3PDIa1Lego8dhC+2zGJ4DcFpiXZBOvwgYzHmxAHUN+oj8AO7zRkW
 oB6hE5stuirOk0EFLj+27GTgFS58yFdvqL0Uok9WMj9nr6eROhIsltxzSOlDjdPS8r+m
 o1+A==
X-Gm-Message-State: APuU4Z/AjwgpMor13/S0pFzgtEqYEqHCcU4q/mP+THGq0+dLwv9BmK+n
 NdjI61e4h/Ui5C/LUlZmOsMBCXijD558asSiwkokWn+FlviaRFUssf/pRL6Iew==
X-Gm-Gg: AZFdTZeE7Si9vDVT+r/cLUbhuic4VOmh1WlZGgGurcm0e5KJXuLBP2DbmLBuel6IIyD
 t1ZhZZva4Acp11iKdw5j9X+5VUhLokayuJyK1Vq2pXRY1jSLjI1VOYmXcgJpgy51ymODss5kGoO
 vfy8YBYyw0l/pxW37hezqdqMzftJdVqtN3pO8os3qKXReM6fkWUddzTCx6qQy8KztxYeOceTtfI
 U8zUorZ2aKPVP9buyP57B6GUqb2RtmKNUwGKKnOi/MZkP6GCY5vOP/PGub6vTJRfvuw8tXU/a3B
 nyn3MzIu3dKHIAM7EKFcaK7NFOf4M1lBwfIh8JDFj5vF8KqeUgR6tJ50Z9wmSz6WnfCr85cdNta
 +nMcgLafOwMPCzJG8hXA0eJkVQvlAbgWF6oZHQzT9I79GukScvaAwSug5zehDy5Rm/ydJym47CD
 nLyVSwgey9840MtYOZG08NL+t/sIC3s0tEzoPJWsXJ8lZLzwon5pTIk9NudX5b7ZtA+uWXYURc1
 UZvQtdiKbn5vmwonIoeP73NXSCBIVCMfAqozmutgzwBlhEeIsgtcAVZYLveFAqmj6/uY2UHKSr2
 6TiY+eXd8ilLk+rB97F610wgydmLBeyGhoDmQAbvq4QL3xi8zT8cxRbql4vDCnEOhF3QcUYoNzy
 EKEF3db0HFYhfC9c1Zakkg4VsH3IuF+34Qwr/JbA6SzNm8MYIMlsvdItNcte1y+lVxqzOEij7FI
 D5nEFuNFq4jnEILP/J6vlsY/hZSqJjgQcZ+8/zDsBbHKrOpL0=
X-Received: by 2002:a05:651c:4203:b0:3ac:f258:6199 with SMTP id
 38308e7fff4ca-3ae7fa698b6mr92874131fa.22.1796130458661; 
 Tue, 01 Dec 2026 05:07:38 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3ae80572914sm86923721fa.39.2026.12.01.05.07.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:07:38 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 14:07:15 +0100
Message-ID: <20261201130725.346386-6-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201130725.346386-1-roykollensvendsen@gmail.com>
References: <20261201130725.346386-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 5/8] package/qt6/qt6quick3d: select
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
