Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EAF606A31F
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 10:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=A7sFUxas;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=QF3dQYfT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 33C6540F40;
	Wed, 16 Dec 2026 10:02:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qE1E8bbFgQ1i; Wed, 16 Dec 2026 10:02:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 52DAC40EF6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797415375;
	b=Ns4jFbc/miD8XnLH0VRoJcSSWBvMGhxsKWyDfi3E098AwAHve9jxCF9rEWFPDe7MqECu
	 ERTOr0UEcWFQ0cy3WbNjZxFGtpncAA2SGWDljRE391DUG7blqEr1hfUJ27coHcLcr1Mc4
	 KQK2IfLX/YeLvyW3uzZcgFbPdD72DK7pDS2UVnoGvTIskoyh/Yx9ZalSV/ODRUOZh0emc
	 frwXu000BRHMDVQ049DMXFEI1KEs9N3/R+mvUOrw2dnJEhvUvzSvW8kTE+Kwg9GSRoFJB
	 ia4Ns+VIcf2OrDQSBmg29MdRPvoVhZnvk7ifXevI7+sAMC/cftKrmAASAgcDJWXl6mg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797415375;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ep7a292r9hv6FozHXBgtzTOvbi8b6mtsqPtKxzvewfE=;
	b=Zx/iCFsEQHSZOQjBT1QcsN9A0IXpEvoBjRDpbbfqBEjeWsuRYjQwUVcx78MBHOVCB3tE
	 O9+cpOxbVkawhbBRw9+vC9WnMCoF5DjSNO2s3K9AtyHM7NQoPpdeTxCXJjaSIu05ke7k7
	 YVGETj82TtcRjaoe+DC2B/ngQZI31Y4zFZ6xL3cyH8Q7P+cBsEjG//GEWQMotWkGoe/yT
	 Mrs36nZ73bdzFjYmEuFzRVVvrLUtm8ldT/ovZQ9rrM3q15LlVCFPVOGB4srGn+qoB9YF2
	 VAwxV3XgDs7/v8NNqmOaYq+OhKWPoW3jFiFNgDAcV6heNOHF6DHCfMzPGzD2PeHPJLQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797415375;
	bh=Ep7a292r9hv6FozHXBgtzTOvbi8b6mtsqPtKxzvewfE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=A7sFUxas2qVkDq9uGoEAQDK9HZzKW6QH4fJSmlc4i94uPCgbVjaerQcenCBP/w/yt
	 xfz4LUjKgYAjiPlnSSJ1/uTwoWH9QzKLpZDO2vwZxT/xKgdIr8blEP8JleskBvxAYJ
	 M2pcDv1ayb9/9/TNAscvHB9mV8SfWjoBej6Qc/aBFRRlHBDM6Zuibr1BsViYfTgsra
	 LMGHdMpNQuaLvkENN9k8pwze0OT95mjripS6Q90L6DBxsetnlRTPeW4XxUE3p389FB
	 QivNYJ7i1LSYzPCxqa4xSynnJOGCG1t4z2uATqUDodRMw3maw4dbxT/e1Lw9QSswPj
	 daDsmLXexOQaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 52DAC40EF6;
	Wed, 16 Dec 2026 10:02:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DD311E3
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:02:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3B43960663
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:02:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id il8ofYzAqZyR for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 10:02:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9C92960AEA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=QF3dQYfT
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9C92960AEA
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:02:51 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=QF3dQYfTYVxVruyqqHrJu+aitlxs8DmHxislJ7TrG5UM1dU9/gN0p9hReuxljX1MoCcNnd8n5ssB9oCi3YM8+4pHE6wTvBMQ78YuZlBk43iv3FM4o/3979KZc5PwOJzsg+6bLONqKh58+IWwyTMhsbqqiMNPNKsfFrzEFzrUfOVOfAf7ytMrByI9Z1S9TIsbpgUcpYRkuom7+XtRkdBYEiPQzfQ5N4Ucahj6rOLIvionhLS/TNt9iu4rnju3YctNGoJwFXqognmOVHsupx3OUMNOc0RpafDpePm53J2nUV0oYBtK2/C4ccYS00JoaP9dcHh+zUNdbA3TQEI5XAD/kA==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=vlrhelOIZJ9213HBG679Q4EAuzBzXExAprp1hDQOh9Q=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1814619322; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 10:02:42 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xdlqK-00000008ZxD-41XQ;
 Wed, 16 Dec 2026 11:02:40 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Neal Frager <neal.frager@amd.com>
Cc: <buildroot@buildroot.org>,  <arnout@rnout.be>,
 <luca.ceresoli@bootlin.com>,  <thomas.petazzoni@bootlin.com>,
 <michal.simek@amd.com>,  <ju.o@free.fr>,  <brandon.maier@collins.com>,
 <romain.naour@smile.fr>,  <romain.naour@gmail.com>,
 <ibai.erkiaga-elorza@amd.com>
In-Reply-To: <20261215092107.1194159-3-neal.frager@amd.com> (Neal Frager's
 message of "Tue, 15 Dec 2026 09:21:07 +0000")
References: <20261215092107.1194159-1-neal.frager@amd.com>
 <20261215092107.1194159-3-neal.frager@amd.com>
Date: Wed, 16 Dec 2026 11:02:40 +0100
Message-ID: <87ld5ppmpr.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2 3/3] boot/arm-trusted-firmware: wire up
 xilinx-scmi-server package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Neal" == Neal Frager <neal.frager@amd.com> writes:

 > Wire up the xilinx-scmi-server package so that it is included in the
 > arm-trusted-firmware build when the selected platform is a versal2 device.

 > Signed-off-by: Neal Frager <neal.frager@amd.com>

NIT: You have marked this as patch 3/3, but it IMHO makes more sense to
add it right after the scmi package so I have done that.

 > diff --git a/boot/arm-trusted-firmware/arm-trusted-firmware.mk b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
 > index 2aaa7e3d19..e3384ffde3 100644
 > --- a/boot/arm-trusted-firmware/arm-trusted-firmware.mk
 > +++ b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
 > @@ -71,6 +71,11 @@ ARM_TRUSTED_FIRMWARE_MAKE_OPTS += \
 >  	HOSTLD="$(HOSTCC)" \
 >  	HOSTLDFLAGS="$(HOST_LDFLAGS)"
 
 > +ifeq ($(ARM_TRUSTED_FIRMWARE_PLATFORM),versal2)

This should check for the package and not the platform, so I have
changed it to:

ifeq ($(BR2_TARGET_XILINX_SCMI_SERVER),y)

And committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
