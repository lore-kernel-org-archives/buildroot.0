Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9329606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 20:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Xlvw3Vsg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5EB156069D;
	Sun, 13 Dec 2026 20:22:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tBNPayITWeYI; Sun, 13 Dec 2026 20:22:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F25346063F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797193345;
	b=OdBrl2dKLOS/hJndt4fmskmCBLahIcTTQN7UeAaiO+MWOm7e3dELHBfWpR63uwuTwVZ1
	 oD9qTizgj8GBT0U70+kz4RPVDdNiRuxvDSRS4an2GnSiVT8WpKUwQPe/cV4HooPAyy1iL
	 I3Z2u0Vehv1F55h7Izoh5woLX4KbfN497sRC0vPeXR8XSimAywZFJMCadFb8r0QKDwIYh
	 6zLKvZbv7ynnp+TSbzHHb/XereNNuT4F39QdDTQHxOSin8B3BEYPvpt9NRABRWdVNVGGm
	 EpTTPxrxiZOagX+l8xT6ktRm+U3mfwZOszXAQnCBYOUSWtjIyautymgvRZ29gl4m/6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797193345;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=xfEtdJo01SO6FZHiU2At7nky5RxEVKBcr3WB4/oxIhs=;
	b=DXx+cuh+bqRWV1Q9P24DnI2NVzaBShwmx5iurIgKaEDXw6kRPbDkbU+M1HjR8UytvLWG
	 TtKtlm9l9qYzMuG8Gj6VpbtzE7/q99hFAzjmW5A9zlq5IQumJMzmv8ACNG2ZSWq18YrvZ
	 GPXNjVg7yckK/M9XKbMKhn2ojiiMX3814mfxsCK91C0SpG8Er8vBrm2G4McPlv8LbjXM+
	 IZpNxNwvv0+LS0jjLjbeFehPiwxf3bKUUmPakrE2wNrljvo700b5kaq2WEnEj+XBw+LRa
	 VdapIUcbB9YzJhflK8HkbA15oliyhLQKn5/pc2s9wsF1qbfpZS41DAM6q40yZWpQMig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797193345;
	bh=xfEtdJo01SO6FZHiU2At7nky5RxEVKBcr3WB4/oxIhs=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=Xlvw3VsgqQ5yKK/szFe8o2FHbvIcanHjw2ZCeBxI5h6EAcm+LjjJ48Lngno94OvLE
	 Mnt92MUCvnQCLdvBLIM1kuJ5tRr97ms8eaG4yywUV9Hkj11Ob2BYJKcrPmo+GO+NQE
	 Y1hM7lQmFVF4HlXLSsqu6bR6FwMKP/BOkR5ROlkb8FLZ3+HbeTTe28/9id2QNXxPC0
	 xRATZ2sRgNsoOAd5A+XM1C8KxKFPqYWVoEuB/anTM2DMZuf2i81PXkkpB0PISTBEyf
	 1GQKRtePHJeln+CHL9ZLmKifkTZYofGUGSZtITyXOSFLEb0q4bhXvu4HBcZPJgZShw
	 sc7IEw1nbQhEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F25346063F;
	Sun, 13 Dec 2026 20:22:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5BFA8364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:22:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4BFA780CDA
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:22:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D6qHQkY5pcew for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 20:22:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0946480D34
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.19;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0946480D34
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:22:21 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797193339; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:GSFMGmroHv9A5N34SHu2cvqt/vhH
 Zs8lW5kgw2V06ZLqGiNQ5d11f/xirrEpfNHL7kSsaVxM6tuSM27gPFcvb6XYbMAlLl/L7JLxzwU
 pQcNORyfksR+bFkgsvgjS95cyE/d+N7TgAZRgh9T2GS7uaVEq8u2PJ9NWcWQFv+rGhDP+Nyas1T
 A1OQ3qWsaoRz1x6MuFsa7ifUNItAkOavvNfVm4vJwnHMTsj4f5gZQdva5mEuB9Npp2JVQJmT386
 aeK0gD8uEcne8vyiDqbduua0ZZFdl1x4THmMimZqrHz1KcNuQwp7k7LDsRt5OTard5sWhLG8Mca
 dSc/Td/m3JURoQ==;
Message-Instance: m=1; h=sha256: d6xA0eqrPx3u/hJOMPldzO2GMXWPlfaPbqksvTr1ClQ=:
 pQxG1QnCsfQ1hytgw/w5YfFxy99szChsQWDkxANKToc=, sha512:
 oxyyZk7Nv6KguXKx6tRh+iWhb2rEI0D8ItLxleSNzVEWiaiCuy8popa25jFgtpFmGU0NsoFGhZ0TmdHoINLLWw==:
 zdZE0HxENAXfYti+ZNE3T7cGsbS+/p0AXqW3n4PlU4ufiF11z18VX5SJevzei2AvHNuT268XJNrrXY/PwH1pUA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MFKKh-1xfFqc06LB-00Figb; Sun, 13
 Dec 2026 21:22:19 +0100
Message-ID: <de90ac70-3447-42b0-953b-4503736ec37c@gmx.de>
Date: Sun, 13 Dec 2026 21:22:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
References: <20261213104529.71094-1-bernd@kuhls.net>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261213104529.71094-1-bernd@kuhls.net>
X-Provags-ID: V03:K1:6BMtN+de5uJlDLsJ55aHE2L+r67SuRLr5IXfBtNkUaeP9NAxGGs
 jfucmf6+oCm1YdqWeT/DjEDgLC6ug/cMwssF3sf+umAvJ+NvZVtto1qpnvv33KlQKKlF0/V
 v2AcyF5dQLzhqGIjrZkD2iap3q9CmhO8gxfxEJDFYulONBj/Vye/YoGJIEat1yejIXhSdap
 wC0K92vcN0t2livC7wh0g==
UI-OutboundReport: notjunk:1;M01:P0:YSWmWw83rHg=;o4AcIdXDTsYWo53vNwV2Y/24sTm
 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
 dtuzVI9qoj1/m5Xe7dB06ILKCNlSxiNabtwmA==
Subject: Re: [Buildroot] [PATCH 1/1] Config.in.legacy: remove double comment
 "Legacy options removed in 2027.02"
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 13.12.26 um 11:45 schrieb Bernd Kuhls:
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thank you!

> ---
>   Config.in.legacy | 4 ----
>   1 file changed, 4 deletions(-)
> 
> diff --git a/Config.in.legacy b/Config.in.legacy
> index fe698eb968..0dc1de953b 100644
> --- a/Config.in.legacy
> +++ b/Config.in.legacy
> @@ -207,10 +207,6 @@ config BR2_PACKAGE_PYTHON_DBUS_NEXT
>   	  longer maintained upstream. python-dbus-fast, which provides a
>   	  drop-in replacement, has been selected instead.
>   
> -###############################################################################
> -
> -comment "Legacy options removed in 2027.02"
> -
>   config BR2_PACKAGE_DBUS_GLIB
>   	bool "dbus-glib has been removed"
>   	select BR2_LEGACY
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
