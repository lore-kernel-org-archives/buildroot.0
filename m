Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7B0606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G5k8ZS8q
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 94F4A61C14;
	Fri,  4 Dec 2026 13:02:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MwSQmVz-4qQv; Fri,  4 Dec 2026 13:02:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BDAED61C25
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389376;
	b=pucBX63z4h33hj0NPq64bV3sO30DcOguVmm90RCCGfjdNkx/FAPgOOET4O43mbysvMBp
	 nYn1MKrnuqxb4Qd9zR4SyCBfcf0PU7W4Nulv0sJUX2RqOtyWiggaZS+hORfSHdyr5fAvs
	 YEiPdJ3X8RjHH3PH8mZQdc626kVzpgSPUy/jAsOmAjHFZm9peI0xdHBHwlZbidMa2K72P
	 iwxWJSkCqnQ+ToR+rYanm+2kIy9ELcoiM6bBUC4lcfe1q/cgLYDsvAiD3modFuulE+2fv
	 5XJVuAd4AR4Vf1s/8sSC0QPjALDDGl13ps6CUM2WuouuMALSEPPGzNW3NC2rqqvTUeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389376;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=p+uv0VwvS6cOxxc8c6ebTIFd0zAHD72A4zYCBuS4Wzk=;
	b=Kp3Dw1pqIaI2vSxU/D2e9vN4l1gfmlu1KoKDAqHuCS8MuqAaxle9Q9VnGlNKy7RntgTk
	 Vj6PMCZznO+/l7N3tGmJsHUMkfbn8gtf0LuGwEdPHWJ1MqJSR9oq280JMK04Y39NeKYpv
	 5KEaYrPM2VdKIo2YSjD/SBPFzLrlYHkcFoAJ5J9WikLw1mkayQ+jrqwoU0v6uyhit9njP
	 9f0biWcxyuPeji/Hyy1C4Z0UbKEVfdpuNRH9vJdrfILejcRCp4vMFLR4vIahh3Mbh7erJ
	 iY5+7I+wT50QgRtheVoZM6n80nUQPtmCBPxhAoFEu9jMaf4xE3fYGvzw6q9P/OtR0Nw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389376;
	bh=p+uv0VwvS6cOxxc8c6ebTIFd0zAHD72A4zYCBuS4Wzk=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=G5k8ZS8qAk6IKZwLmzFeERH5mOVkSJhRsEc5Xu9mgPEP1gAOokr2QaDuW/WtSxCNj
	 9yEMlrfv0mrHo/Ca4jIU0aKxDe/YPILj5b7cjshd/kZdn61HGEhynswdd1eX2iPXi+
	 h+JWmn9hdkBouShoIvTs9xTmh+xPR30Mi2DRg+7taNFDDYMAIstXmhVst2XL9Xkkx7
	 39M3JWCY9ciRfQwT4xIUgDgKhtwsQi/DG7TXY72UW12mBniknICUCve/VdIr1t7PZb
	 uK21JYVsTUh4RZ2gKd+oTVVb9PC+/pIrqIZPHmUMt6HHW1tUGUsAT96l2ewpRezaP1
	 oQoxYrYUgyycg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BDAED61C25;
	Fri,  4 Dec 2026 13:02:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A4D41E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A24A140E7E
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rGtfoX-ra1xF for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1FBCA40E8B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1FBCA40E8B
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:53 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so4608655e9.1
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389372; x=1796994172;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rQSgPqwhrOJM9M0Mav4fPxf/oNZwD569X8bb8mFIhfQ=;
 b=ODE/cu5RY7790aZreKiwLMGmfly4Whw3Dk85lyIxNi9Z8XMBhBZG5AT9H7q0Ro9BU1
 NyguK0HT1xVvK4PjA8EffTWAzic9ZeoNsJvJY4c2noJyhUdyzhLnvn8SCQSorLs87lcz
 S12lvRfxV7Vc2Iny+KK7bf9ZplzDInmvoCnWDoHazTbGCRtgIERS0qPXq+bJKim3qDW8
 Jlh4kusy8IHZahYnhvNoolb8PlUeef4HNA0ZDByxmkdMxNbhOCZ8WUtdwyUXR/D0TAJ6
 oQeLvEO/VbAJc8zel+qsZR+rljKFUhxXLyTHu+gkw1p/fLXftQDKnKwC3GW3hEiY/9Zz
 CFHw==
X-Gm-Message-State: APuU4Z/peUc4v0d3JF1u2sgzmTyE4cNAH86OIXHc+4lPyHZRIMfufhza
 9UfY1rXpp0Jzg2N+zYQmYfJCHOc8JY6fYKxb1z8Ao3dbDV1VxnO7NfqIu1tk3BLLTW4RWsOqvL8
 5SJoO7ww=
X-Gm-Gg: AZFdTZfGBR1CWmFCCT7R1GRPUV8KRpUpYy52xY/qj+Q9ENE/IpeMI2GRmAzvQ/D2SBX
 TwLo4K5Mfc7DBM2eDugsh8mSlL6wvtO5n220C8X9f9bSyKDXRcAJiE+RdkliNrhU6U32NzTndf+
 gUZT1/uz+OXjHiOb5KYXDT49tC+FOlvSNkl8HVXUluHkgahLvT3WKjL9qNago0NCnFYbXtgWMbr
 ONW5PE1Qc8bcYN5LvWBLhM/8EpATQrKl4+uJwK468QHHq7aFg2dLKYpHIsG5O76IWEAR5XMYmLd
 QKJ3RbVZdmuvRiw2JabajA+HLi27XXk94hRaXT5VYu9AQ3z6kwlFTlgaM8eGChjYmjnAG7FQV+5
 JL1yawKiU0OQTc6F3sw6tFAHg9WcJPFmULWrbF51Dh4sYRk9tM84b71G0VLO9yDr5bdCsNFZQH2
 og/IjqDVuh5bpm8LP+hxFDsS/vBPdf43VFZi+XJj5xyVfDMA0pozigicUK+h7ygRiv4Rb02+QGK
 MU1TDvBdihHo4r47rdbsmPvgvO97uobVnQhmq1JCs57AdfhNdBJDxQhXIIPj/uJcgnI5jSyrist
 MclUOD/M39gQ0BJs59rXHDFEHqWJ4Ok=
X-Received: by 2002:a05:600d:82e1:b0:4bb:6a5a:7824 with SMTP id
 5b1f17b1804b1-4bbeb8eece0mr38852705e9.30.1796389371738; 
 Fri, 04 Dec 2026 05:02:51 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00dafdfsm149270825e9.12.2026.12.04.05.02.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:51 -0800 (PST)
To: buildroot@buildroot.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:48 +0100
Message-ID: <20261204130250.1526027-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261124091250.2377810-1-angelo.compagnucci@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] DEVELOPERS: move libkcapi to Angelo
 Compagnucci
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
> The e-mail address of Tan En De is rejected by the mail server:
> 
>   550 5.4.1 Recipient address rejected: Access denied.
> 
> Remove the entry and take over the package, which would be orphan
> otherwise.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  DEVELOPERS | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/DEVELOPERS b/DEVELOPERS
> index 1cfa212f15..59fad7f26b 100644
> --- a/DEVELOPERS
> +++ b/DEVELOPERS
> @@ -241,6 +241,7 @@ F:	package/jq/
>  F:	package/libapparmor/
>  F:	package/libb64/
>  F:	package/libdill/
> +F:	package/libkcapi/
>  F:	package/mender/
>  F:	package/mender-artifact/
>  F:	package/mono/
> @@ -3240,9 +3241,6 @@ N:	Takumi Takahashi <takumiiinn@gmail.com>
>  F:	package/gsettings-desktop-schemas/
>  F:	package/libcanberra/
>  
> -N:	Tan En De <ende.tan@starfivetech.com>
> -F:	package/libkcapi/
> -
>  N:	Theo Debrouwere <t.debrouwere@televic.com>
>  F:	package/pugixml/
>  
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
