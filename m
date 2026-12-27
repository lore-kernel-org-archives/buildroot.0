Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D542606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 22:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=I3jtwSbe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA828605F9;
	Sun, 27 Dec 2026 22:46:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 07ps62YrdJgs; Sun, 27 Dec 2026 22:46:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 15E6E605EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798411568;
	b=fI4Iej5Lkfjfdw6OpHJSlJUCcTyBLqA+7Gbuilp8F0zDkEFAheCdue+ECoREV8XVChVg
	 vx1yjv8L/Id7ly05lavMhQ8emcaFgJ1f6T4hGjPw+DNn+7GaBON7QawVm2es36h4TL3lD
	 V45WO+IC1g2oXIcb1UeDy2HS2SDbqgubuagvpe8ffk3AM1BdPV0nqNBtfg3x+4UejtkmS
	 20FKIPw8jNpIv3f4x792uvy6qoO0SzK3eyz9pWC9SUVb3ytXrQ+TmvKCEnrsY024JENvc
	 i0+PT+4c/CwBUEFqIVx1SjcgaPtQrNrTIlKqrxHCf1n6ZoqnabIWcFqkkaeMtiCCLEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798411568;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dIDoijRivuuYzM1LUMo0dmnO8HOaohwJ9hijkdPl4yY=;
	b=XEqJqF3bDzoqCxAhjiJYjRlRhWXiRrgebPMB/5BX5AG4TrYtkFUB/Hi46rQEeFxhnlHo
	 ydbmGfyX6PjO4Hx4ZFT+eId39iPHEUgSAV7OI2VKx+YPa7JuMdP7zVFsTppX0W3bug+eS
	 ogG9edaUHlT4hKqGatvdE2ndKbRA0QcwqU5VqRCFKI1N3U+r3UEjzHRARQZU0Cz8iijwF
	 LB3sQUihMSJ6R/wdlsJaSqbQYmXcXhB1widABQBlrHEggIS/16vXb+SrGNP3V+fFIPQQA
	 ERO/6Trs5cYBmth4TlzSgqdle2zNeUcDa6qoTxA7C+uGnpHjRl3FvoKVJNZjbhR5G9A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798411568;
	bh=dIDoijRivuuYzM1LUMo0dmnO8HOaohwJ9hijkdPl4yY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=I3jtwSbe8zwPFhMPnCs8TC38UwJuNJxip75VPjR5Aa3o7A8ksbKbsqAWnPv0t+JM0
	 f2OXs5SmOQgYtjoOLWHI4f8xlLVNcODk9wB8NQvkY4uCpP5gRUvTVdw2zzfRx/bSy3
	 iXiqANLe1pKczvw2k86oFsb8HBFZj9lPslBGOPQiqhMEmusIYxUD/63l4VqtwWm7Lx
	 tRTkUzvm+P1qGG3wXhznsVftAkC4jw2w0pcEOXwkq2hi7ui6fbkPxhCUIrmlLOn5dB
	 sFznmaJOJroWZgXVtfGaCwPd5Cw8D1Yc6TqS0DWnR6HXUNSAEKN2YWx8CA5w5bDbA7
	 MMQL55RKzgiQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 15E6E605EA;
	Sun, 27 Dec 2026 22:46:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D4C92A0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:46:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BA80440522
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:46:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DlbLoe8nEV1G for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 22:46:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E4D6B404FF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E4D6B404FF
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:46:05 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 056F3C12D4D;
 Sun, 27 Dec 2026 22:46:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0D0E2604C9;
 Sun, 27 Dec 2026 22:46:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3D69911550051; Sun, 27 Dec 2026 23:46:00 +0100 (CET)
Date: Sun, 27 Dec 2026 23:45:59 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <azGVBwxmDTVtSv71@windsurf>
References: <20261227221916.1913943-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261227221916.1913943-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/fwupd: bump to version 2.1.10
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 11:19:16PM +0100, Yegor Yefremov wrote:
> https://github.com/fwupd/fwupd/releases/tag/2.1.10
> 
> - Plugins are now enabled automatically depending on the available
>   dependencies and kernel headers, so drop the plugin options and the
>   other removed options (cbor, consolekit, curl, launchd, libarchive,
>   lzma, sqlite, systemd_syscall_filter, udev).

But those two still exist?

        -Dplugin_uefi_capsule_splash=false \

ifeq ($(BR2_PACKAGE_LIBMBIM)$(BR2_PACKAGE_LIBQMI)$(BR2_PACKAGE_MODEM_MANAGER),yyyy)
FWUPD_DEPENDENCIES += libmbim libqmi modem-manager
FWUPD_CONF_OPTS += -Dplugin_modem_manager=enabled
else
FWUPD_CONF_OPTS += -Dplugin_modem_manager=disabled
endif

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
