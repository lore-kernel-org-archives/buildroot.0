Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD217606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZKSGd/g3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BAC7761C14;
	Fri,  4 Dec 2026 13:02:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pbEsKp7Yw9h2; Fri,  4 Dec 2026 13:02:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BD5B861B68
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389346;
	b=kTO23+NmWSo2iTl8oxKJpiC983tTEYsaE/tS2VKXXknMdyrkxVcVKtQR5QclqvGtp0M5
	 IM3sNAId9C5WPaf+yEPtJh2biZXT/IErbEVNyFEg3tdzf6bG1rDrxR5et+Nvvq77uxIN+
	 eQgwc5NGvDz7PVm/hyUxmC0tSqbaChK7r788var9iKwTJoCD7XDB5KPYuC0lRDzxhw+k3
	 wDZP3rn5HlI6uhvjIAuH6LQ0RaPdYGWXX0+0d8pucqkAP7bUIXuxvgpngK5tcpGFU/eCL
	 WYw8lrvA+ZnkQK3Sdnueh2TH5hmvRFqVmoPd3IUexpVmkuj9T6QV104g2gprlIUBDbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389346;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VOvmy+/aZihrqpY/kGhjErhkika/OdYFr47P9aWrXIU=;
	b=sGulKVrTk2/+l5mibGILmgIpztkj14iHBK3YdbDnXOdXlGsGEKXQnUJl/WTgWv6cUxHO
	 pQp4X/l2tncA/V6/0+EF2IhbjK19SAi4X95A3xDAgL2NgJk6EM0yzwuXqLu0YPoNLWiio
	 nTFzjnKHEsf7009R1Sy3u9a78usqOU7dU7+Kt5s09Cd/biJBdDbMdKtJuYEafkz75GB64
	 tcrhsm5mnUiQocseYE9fxM67DYSZCm1Tfuma9C/BuZHSdvPAk0Ku1IzimMUPa/zCdOGUe
	 A1blshZkpbJzTL0xSdSPCn5ioVGd+k+rcf676KYnsuONZDCxFBdWdxyvKG0zaXThKCg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389346;
	bh=VOvmy+/aZihrqpY/kGhjErhkika/OdYFr47P9aWrXIU=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ZKSGd/g3pwTzy2THZExVnYMCGtiHQv9KxNu274n5VuveAY1B/LySKcJLegKBpCUxN
	 NwimkZxsZ8p+VOs7h+Sakk7TkqItql5oRPSzFdhYXY+VOScxP0gWMU9PpoJSeWO+8g
	 TKod/4nWDEB2/yB2KfHWO3PX2KuiWPlAZQISkhh/4ZWdDsM0vHEsmECYyPLBdg9NWN
	 xzPW2xIeHw1inJUPBTIXb8EI2BnihYhpQgqwWpUR8pFqKnYqTlpU5w/PFSHc9/Y8hd
	 R3iRzF/mOcrozgMnAnvsF51tIt556taE4xBXAJBX09A7iqSF3pA0L7bUzKf8Ap0I6D
	 lNPWXVzPCPJQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BD5B861B68;
	Fri,  4 Dec 2026 13:02:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 016B19D5
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E786540EA2
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i7ZamnNvua_1 for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E3D5A40E99
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E3D5A40E99
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:24 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so140597066b.2
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389342; x=1796994142;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3lhyFgOKeqSzCXy2fAkgt8t6yCjX+SfZDJKwIHoKgd4=;
 b=gY7LymtAWjyuxcAI4tH7y+x9HnpkBr+npB4j8rPzkdDErSGlw4+oMPyuFn8xu214lm
 JkZ9gXReFE9zf0K0IMhYB7zV9LECPZATgnWkAO9F26kcNMlSsXrPmeJVptnBnE3zeG6E
 F0Qpak7wxikC+ARvkHaDfENyt+P9Hp3RH9yx47V0nItif5PqeyrJFiwYgKt3xcCZ1Snu
 itdBEX2xORNRMv3rZjLdv8MLFr6aqgvqDsl8ymwb+BAtP+UnMcPqZznFfEey0v7Heip3
 OnpUXULvRHHOQn8ejNTcDRlb5qlPfsN7SQsMij+I7BSGUR8406eASoRGT+TEbbD+Jy0W
 yX7Q==
X-Gm-Message-State: APuU4Z+EykJKpG6dQTvDWAJie/K34d6x54+tPxkP38/t8dWdMarkssRA
 cEzSv+OL6KN/VZJIAgTw5pqc4rik08TYQndVpyySsM4OFtJxSU4gCSH1lPSPK5u4hn2jlh213mz
 65OR3yJc=
X-Gm-Gg: AZFdTZfkya7GJi9BXfqzajRPLL/fMg3KHVylgKgZvjnaAahqvQJTrYsHmn6SloCrh55
 kUo8rj7/qb3zIkdeV+afCSBnvQVlVIXXL71mVI1KQ6dvK4ySMBE7Kx6BxPAl+9Q/l3yiDge+V5J
 8n5U+zBqGCyTJxi8/I1lPuETMZfeoUDIhJd9sUaECa1+6Q0bOaam5cxkKqa34uI1vjG4CESULJ4
 yUi5M+adTEnXOoTXRIVvpX+Xs/34X4amPczmetsJhTutQ2cQqi31ZEs6JExnDUilkOqmXNS6MMm
 +W8UIlvp4xiaGIMc9p4YeUTrM48UhXCkix6aTVJGzfajxFfsLSU50rEbhREwNL7zJ1zcKWQbTEn
 CkNqMn+/4/K4VAxwSf7o9gjzZ348Zq6nyPfOK+s7r6/3UBx1pHAruo8XpgQ8yR1hKLTx7OfCQH/
 DPboTHXkG30jBFSzM0vfOuUldR/nqVZBtn/3qAO01e+9bpLz9rz5EIfYUFFMhxFsfr6hf2zXrfr
 /A1YBNQ/f3jIcWXX0E3/lQUA9gaUwKi+Hf7Q7wMTWLZw0nz7tljv3SBtsh1rft3q1M9TTKE4N6B
 g86yOo34hW2DI6Qn11NuyKXHP/BC6pg=
X-Received: by 2002:a17:906:478c:b0:c52:559b:9cb4 with SMTP id
 a640c23a62f3a-c5261ecb0eamr133679666b.3.1796389342434; 
 Fri, 04 Dec 2026 05:02:22 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm4970542f8f.34.2026.12.04.05.02.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:21 -0800 (PST)
To: buildroot@buildroot.org,
	Fiona Klute <fiona.klute@gmx.de>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:19 +0100
Message-ID: <20261204130220.1525726-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261123091624.1331936-1-fiona.klute@gmx.de>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/2] boot/uboot: point at official U-Boot
 documentation
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> The official U-Boot domain is u-boot-project.org, not u-boot.org.
> 
> Signed-off-by: Fiona Klute <fiona.klute@gmx.de>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  boot/uboot/Config.in | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/boot/uboot/Config.in b/boot/uboot/Config.in
> index 531301d0c5..691087e9ef 100644
> --- a/boot/uboot/Config.in
> +++ b/boot/uboot/Config.in
> @@ -176,7 +176,7 @@ config BR2_TARGET_UBOOT_DEFAULT_ENV_FILE
>  	  configuration variables.
>  
>  	  For more info see:
> -	  https://docs.u-boot.org/en/latest/usage/environment.html#external-environment-file
> +	  https://docs.u-boot-project.org/en/latest/usage/environment.html#external-environment-file
>  
>  	  Requires U-Boot >= v2018.05.
>  
> @@ -377,7 +377,7 @@ config BR2_TARGET_UBOOT_USE_BINMAN
>  	help
>  	  Use binman tool for generation and signing of boot images.
>  
> -	  https://docs.u-boot.org/en/v2026.10/develop/package/binman.html
> +	  https://docs.u-boot-project.org/en/v2026.10/develop/package/binman.html
>  
>  if BR2_TARGET_UBOOT_USE_BINMAN
>  
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
