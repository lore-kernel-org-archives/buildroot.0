Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301F4606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 09:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AByYATTj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 91AAC606CA;
	Wed, 30 Dec 2026 09:50:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WiGsvCiC2AaV; Wed, 30 Dec 2026 09:50:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 90431606A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798624202;
	b=dDZ9fNzuok3H8+eG1bfZGSt/fItHt8YpP+YJVy0gypAaHQCz90KK2he65KhOJ1moTnPy
	 vjw/4Yzv+t+pmK6ds3qMhPTycwvLz/DRrwL0jL7I22Wr6+Dw1LjARKcda9AjQ0yQogbTw
	 XKcHQd9nKnHDnMydDazt4eOrZK66d+um9flN7ho6Zlu48SvfA8s3RXHC/FwmJ8sgJ7z7A
	 jsV/ARhTO1MaQn+SSpnLQB6YbGSPnhGy9wIec99GmfcvMQ8RK9TYc53t6IA4+KscBOLUE
	 lhBYFExXP+2HfWDQHyWm+7u1NxplrYyCubauYVyZNwNZ2usEUIDveoQDdEjxt9i3vUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798624202;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=suq9H9caqE1IlX+/kQo9CxwUE/1P+bXgsapZepWipA4=;
	b=r8s7v2EbAcFwrAOuG2JVydGiaFJG3bLdplHQWZiH7CM6z/QSR7KSqPAH8gNvKwYZ4eCX
	 0DD6msLY1fvuBEPZdFTn0Bw3i+aCBlIU8YwG0Z35/UHVcsEXe+ICWuRRExcY0y4tvEuLc
	 Ik1zJ3TfgldpW//F3d0sv/MXii0CsOzmEWV/MNy5ltx72bOk3+naU5FF6QZb2Be0TAL3l
	 lvX4udQFeCmMjyX5Sdj16/FrFK5biuOJ5N+3g1So1DedSJARb13nQX/6o6ds5TabtQ5BA
	 DDigymR1gqE3KJ5lBhLpv7YJpeIuDQEHBVSCHV7lxnzFqpFRnEPt0dqPGCW7upW6EcA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798624202;
	bh=suq9H9caqE1IlX+/kQo9CxwUE/1P+bXgsapZepWipA4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=AByYATTjH2jdAJJR6DiT2p9a+yVTU8+Ksoa0gfF+5FYU+3fqSRrJuDsxxfdNClDJ+
	 61MA52JG8hZsdUuKGK5eexhuSTyP+OYW9v2THSurunUvirUKpGwGV7cydOe0JTDtNX
	 dy9I7RGG2FHS087fZBijWWDwkk/BD8oTp9/MmxlOv7gnfNWCYW1/oVgAgkl8TFpkkV
	 +Yewg/14Ro02yCQ8goDtHgBMccPwjwsSBdKLx60fT5gB1975ilj3YcDk0zfLnPruPQ
	 +4gAmcyuYl6fTc1ddOQXE9lmiN5BoN92s8epSUrDRpueoH/2iK3X1nHzNTRBO5y6Xg
	 nZYUZCmsCTqGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 90431606A3;
	Wed, 30 Dec 2026 09:50:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FA49D7
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:50:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 459CD40433
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:50:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id adnu1XQtpvFI for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 09:50:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AC4F4403B3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AC4F4403B3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:49:58 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 436D81A1CB4;
 Wed, 30 Dec 2026 09:49:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1009A604C9;
 Wed, 30 Dec 2026 09:49:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0F4DE11550051; Wed, 30 Dec 2026 10:49:55 +0100 (CET)
Date: Wed, 30 Dec 2026 10:49:54 +0100
To: Jean-Paul Etienne <fractalclone@gmail.com>
Cc: buildroot@buildroot.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Message-ID: <azTTaBeDqHSLvuEX@windsurf>
References: <20261208-rock-pi-4b-v5-0-d7b535efcf14@gmail.com>
 <20261208-rock-pi-4b-v5-3-d7b535efcf14@gmail.com>
 <ay-k-m5YBiqcWhSE@windsurf>
 <CAN7e4joixfOdPCzs_Ux=PULC3ic33aaL_QkBAS1d3x6ECWf=zQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAN7e4joixfOdPCzs_Ux=PULC3ic33aaL_QkBAS1d3x6ECWf=zQ@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v5 3/3] configs/rock4b_defconfig: add
 support for Radxa ROCK-PI 4B board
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
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Jean-Paul,

On Wed, Dec 30, 2026 at 09:59:20AM +0100, Jean-Paul Etienne wrote:

> When dhcp=A0is configured for an interface via the interfaces file,
> the dhcp request will be handled only when the interface goes from down t=
o up.
> But for Wifi, the wlan0 interface goes up only once at boot when the
> wpa_supplicant daemon starts
> and connects initially to a Wifi network, if configured
> However, if the Wifi network is lost at some point and recovered,
> wpa_supplicant will nonetheless keep=A0
> the wifi interface up during network loss. In this case, when the wifi ne=
twork
> is recovered,
> dhcp request will not be performed=A0if it is handled directly via the=A0=
interfaces
> file,
> as, as said, this will happen only if the interface goes up.
> This is also true when wpa_supplicant switches between Wifi networks (if =
there
> are several configured).
> I saw that when the wpa_supplicant switches to a new Wifi Network, the IP
> address of the previous Wifi network is still
> assigned to the wlan0 interface.
> =

> To fix the issue the solution was to:
> 1) configure the wlan0 interface as manual in the interfaces file
> 2) starts a wpa_cli client in background=A0when the wlan0 interface initi=
ally
> goes up, to listen to WiFi connection/disconnection events
> =A0 =A0from the wpa_supplicant daemon so that the dhcp request is handled=
 properly
> whenever
> =A0 =A0a) wifi network is lost and recovered
> =A0 =A0b) switching between wifi networks
> =A0 =A0The wpa_cli client handles these via the wpa_action.sh script.
> =

> I'm pretty sure all boards will have the same problem. This is not someth=
ing
> board specific.

Thanks for the description. In the mean time, Angelo has proposed a
patch series to harmonize the WiFi support between boards. Could you
have a look at:

  https://patchwork.buildroot.org/project/buildroot/list/?series=3D2829

and see whether it solves your problem?

>     Why is mounting debugfs needed?
> =

> I've added that to debug some kernel modules like Wifi. If you don't want=
 it I
> can remove it, not a problem.=A0

Yes, please. There's no reason to do it specifically for just one
board.

Thanks!

Thomas
-- =

Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
