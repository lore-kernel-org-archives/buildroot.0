Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1092606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 15:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fDqf0UQZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7600080827;
	Mon, 28 Dec 2026 15:39:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hOec9zJhOLfw; Mon, 28 Dec 2026 15:39:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0C4468082C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798472346;
	b=jM1eubGY+PfTPAq6SXdDISSs2hf1qM14PR5OfePBYOR8GyarflzC0Mg7dGBYd3z3fnNo
	 Yb2ojPAizyTyVM75Ar+vHBORq78VFIM0C+OwWhcmEsUY0ULCNvSiYfTjBx74CvZAE86kP
	 RjYBdvTDsYXs0+bZEDxO0/1NnYqRoHq5kDK9P5+vBONccm2mPompBToCYPxPadsLhXiYs
	 45eiQfq5cERhRN8+bsD98VvBeOifiLjUgRmHjfjpHPHo4vQcdsMEqjnyuTkN98e1FSFL0
	 l/mAh9DRa+V7scjEwg5wvt9IaDOPl/TLJiu34eXtXqrtQHoJzy7VUNGqyjr/DjyfOvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472346;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=aSFgkw4FT9/p6p3eV3xOg7sxkNkCYbCZf5UB7wNH0eU=;
	b=SknZYvPaIpgQsPIdvir8kqFnaercEbyM3H7n6uOwE5ocREcepgCGpHbccZTfFi/xp0YM
	 VJwadB4isQcLkS4qyScOSUByt+jYznXNHFPIit9pXcmBRFtJpusD1pglsiT+/NgT5+8qC
	 zx9LfIJnJNV9Lv7Gf31wNSDveGI32ND42IThH5ObjPwC2mgHFR/9f6VBrbfiikDnjlqL5
	 Iba3JnTB09zY8gcSCGh5zTrYleF835tdLOuMQys1+RW3cJKdpQq0GpNNafmFZIlYeOb1P
	 bgs+y4Gd22BnMJ+WjprGABsJGVD/6eW1UCjO0Vsgnc0OlPjgf2VZtUqRvO8/JddoPtw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798472346;
	bh=aSFgkw4FT9/p6p3eV3xOg7sxkNkCYbCZf5UB7wNH0eU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fDqf0UQZbX56DMkM3EMt5BeOqGqvXlMUE/CenIZ+USy90K4AsVYzkM4wDow0dXUs5
	 M3T7E0ZCjC2n1eHdV/BT1iinKTjjnJep2CTSIAg2FMwsyyHeESFnET1c2PMHC9pwAf
	 wNbCDp/mBJjWK9Kcbtcvr7+LqvEH2CjtMZ5iKRTVDguArnlpGDJT1Om1lqESHDug/1
	 6sKi2xwAUJZUkKlg/uLlzYJl3RwzT+fpIWSoHb531+pshrLyUcnPC1jBVnnjq1YoQR
	 ezRDmJ9gKwUaYLAo7M3pcQ/61xNjry8pk28DCXoh6glWES9bKeL81EuZaow2H306+E
	 ulsMO3kMOkysA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0C4468082C;
	Mon, 28 Dec 2026 15:39:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 19BAC96F
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:39:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F336B60632
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:39:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EpAqRM4aU7UW for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 15:39:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6B6806061D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6B6806061D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:39:02 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 133D21A1C7A
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:39:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DD22660776;
 Mon, 28 Dec 2026 15:39:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DA3D01155006C; Mon, 28 Dec 2026 16:38:59 +0100 (CET)
Date: Mon, 28 Dec 2026 16:38:59 +0100
To: =?utf-8?B?R2HDq2w=?= PORTAY <gael.portay+rtone@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azKCT0bMhs6R3aGx@windsurf>
References: <20250124092554.1547973-1-gael.portay+rtone@gmail.com>
 <20250124092554.1547973-2-gael.portay+rtone@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250124092554.1547973-2-gael.portay+rtone@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/2] package/openssh: split sftp-server from
 server programs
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
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 24, 2025 at 10:25:54AM +0100, Ga=EBl PORTAY wrote:
> The sftp-server program is a standalone program that is often used by
> clients to scp things to server, even using the dropbear SSH server.

Besides the comments from Giulio, a bigger question is: why would you
want to do that? Once you've spent the time to build OpenSSH and
OpenSSL, that you have OpenSSL installed in your rootfs, why would not
use the full OpenSSH? What the good thing with Dropbear+sftp-server
from OpenSSH compared to full OpenSSH?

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
