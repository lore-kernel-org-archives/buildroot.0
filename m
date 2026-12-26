Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AF5606A320
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 13:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BpNIZXiW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 564C640519;
	Sat, 26 Dec 2026 13:54:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gBTV2iQobta9; Sat, 26 Dec 2026 13:54:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6C0A0405CF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293278;
	b=UjT8zrnqFdX7bI7Xw8XlKDSASP9vbP5NUViqT7/LXNbh5381QX0yIONeE4WxN2vXpr4j
	 82Drri93CC1VzPhHfpizc8YhLfXYC5HuVWgKX2XAhsGTIuffmb4nor3DsCMvGs3/GfvPK
	 IbCvIMvj/S8GOUedSLhjw3dGsQuougycrRpfB3N2j/Z+gaVlDlCBsrAdId9nfNJS4OWee
	 p4DPNxXgSaS2XFoAUBcqjPxVIedbHjy7yO+cMfll9pNGz1m1jPae7cmr0LWjm2Dn/nhcM
	 oCT0tD12vRAWaWhwtS4EN6Ix1OeajmuWTD7zSFUw9rBAXuTakbU6OIgNpvugQQpcp/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293278;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=E/8wljUKQ1mSa6PP1KidR9+GwymJVjDl2/PSE0tDBUA=;
	b=tIyekotKfo6kt4BTInyKctTEvST/LNs6Ri4/8H61t0LJghAVdOte8F+OtzYeUWvJK2Vo
	 vPp29LYG8FXI7hY1WECB66xfrT6tmBb3N+A0pr4WFSaSwN3TLl0Bt5aob5mVuJT400LDi
	 jzMIDh0JBgtRE4YzBKSFGl8QPUhbacJwUFClao0MJGEnlyYSoNZUee9+4yeYi6S22zpH8
	 AoA8K7b8ltv2VQCHBM7ySD+2zAlMtVeCJ+NrW8/FjkbGl82oX4QdckQ0nnaHA7L/GqR+Q
	 VZksFHNydREGNWp/e0VJefI0N86qXg0toabGqn5rPbrbZ3CLVblwMQLgNypODA6Dn1w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293278;
	bh=E/8wljUKQ1mSa6PP1KidR9+GwymJVjDl2/PSE0tDBUA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BpNIZXiWZpIPAM8bps9g8l3GGllWrOM1XwOHdtkK3OJzSbEACLwjMakxCUDtJl39q
	 wLZDnUWMj3+128pMAH1cK78K+EV6MBaJgMji6md0uvEyS3XN5NFKx9D6UR6nPO+8U8
	 07M8alN/2gnoJJjUw+ysBUouD+i6eRpm3VnSd178jgd/5WEx45ovzUYPhyuAT8/lL8
	 MUMp1oN4X320/dgOr0yWXmoQxMERoIikC5uwSA3xVvP4IoZuwt3MyQ4adpqml0reaG
	 HU30J1g695tfHLD81e1ytQFz6KzVwJ4VFLrQSTBm8TPjuAFWdUqZKAumILTKEWarse
	 ddXDjRho4sA1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6C0A0405CF;
	Sat, 26 Dec 2026 13:54:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id ACCA7D3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:54:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9EBC280C67
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:54:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2ygPKGT_PPnV for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 13:54:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BD68C8084F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BD68C8084F
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:54:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id D9EF0C0D63D;
 Sat, 26 Dec 2026 13:54:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CA289608A6;
 Sat, 26 Dec 2026 13:54:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2021411550051; Sat, 26 Dec 2026 14:54:29 +0100 (CET)
Date: Sat, 26 Dec 2026 14:54:29 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Damien Le Moal <dlemoal@kernel.org>, 
 Kanak Shilledar <kanak.shilledar@axis.com>
Message-ID: <ay_GqFtLQczVcBDP@windsurf>
References: <20261102152258.1948796-1-angelo.compagnucci@gmail.com>
 <20261226113637.2904687-1-angelo.compagnucci@gmail.com>
 <20261226113637.2904687-3-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226113637.2904687-3-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 3/3] configs/sipeed_lichee_rv_dock: set
 up Wi-Fi with wpa_cli
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 12:36:36PM +0100, Angelo Compagnucci wrote:
> The Wi-Fi network had to be written by hand in wpa_supplicant.conf.
> 
> Install wpa_cli and enable the control interface, so that the network
> can be added and saved from the board. Update the readme accordingly.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

I have nothing against this change, however, what I'd like to see is
consistency between defconfigs that use WiFi. I guess you've seen my
reply to Jean-Paul Etienne patches? He was also adding WiFi support,
with a number of additional scripts.

I think it would be good to decide on one way to handle WiFi support
in our defconfigs, ensure it is consistently used, and at least
documented in our manual that this is the "one" way we want to handle
WiFi in our defconfigs.

Therefore, could you perhaps review our defconfigs that have WiFi
support/wpa_supplicant enabled and see what it would take to have all
of them converged to a single way of doing things?

> -Edit board/sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf or
> -/etc/wpa_supplicant.conf once connected to the board:
> +Once connected to the board, add your network with wpa_cli:
> +
> +  # wpa_cli -i wlan0
> +  > add_network
> +  0
> +  > set_network 0 ssid "YOURSSID"
> +  > set_network 0 psk "YOURPASSWD"
> +  > enable_network 0
> +  > save_config
> +  > quit
>  
>  * Replace YOURSSID with your AP ssid
>  * Replace YOURPASSWD with your AP password
>  
> +The network is saved in /etc/wpa_supplicant.conf, and the board connects
> +to it at every boot. To check the connection:

One small annoyance with that is that it doesn't work with read-only
root filesystem.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
