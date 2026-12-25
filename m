Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8557D606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UtqOdaBd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 612F16064E;
	Fri, 25 Dec 2026 14:31:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id off2MEvxdn6K; Fri, 25 Dec 2026 14:31:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7F6CA60651
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209103;
	b=U1sriRKnOgRKoCrBAk830FRBfAzi7qFie85+1lGbLnnKQ2vYCFPSINHu4s8hILcgSVXU
	 fEDioIV80D0OIWrnZugAtviPry0SAtCjHF7YI4WyxJh7p3aGPxhBHW1r2K5/fbzQen3qL
	 Vmfs6K1fWbKeRm39jNqMNcYPne8V3VhHXt/NQWF8zsSY7F3Uxdxi0LpfQccnY9J78Bpyn
	 nbxpihn78bOYhPE5apDdrtHoRtnzCfJoedgW0yIs/BW6/RExI6+74wUstpLIJFr+ClkBL
	 1vQOk0elNMx4IdqdiiTEl6jT+Gbq5+iDVjY4sDSo7C3Aa6ri2icjS4Ejyr+nX7zOl0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209103;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=qQ64wJuIH4pEZhGOm2RHrnVsF1gaOlmm98Wlt+Gwpp4=;
	b=YlBoF5GcuipS98dCjgoiHXLclaWD5cjrNC5H9S7d3AL5i2rRydYqMZAP1Ztr65UJ2KY2
	 0SRNMuxOV02EUI62pogNDcHIesQj3ewxMdQLGbGob1iCCB46i0u1niWwohAKrLK1xZSiQ
	 Q14W+W0tLURHFX0mqTdqKCvkMrwmtnzbo4gjIhslZtZTHvhuZWyK8SXjTqKDkKERmkh2V
	 t/K7DvPiKsw5TO/2ZBniv65C7N2MSpBe5nlVTKXM0nF5fO/jRk9n6h/3e7yihNwA6wAG4
	 nwnEABZU0pkp+ZPW3Lr7CnigqxMR7wXRmiuvG40OkMc8WjQbIrUlwmzMzcxg8UHQwrA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798209103;
	bh=qQ64wJuIH4pEZhGOm2RHrnVsF1gaOlmm98Wlt+Gwpp4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UtqOdaBdit4Kccb1pHR2VzajK+lDqmlVhLPcl1/i3bUFmbi+eddfW9fG/r7EYNHw+
	 ZIkBYTCNnLOxfhRjuoki+inKe1qYADXDCzs+p6nTDA4TC0PTmqcRV4g5LLHJi/Bi1S
	 tT9XncFdXMhZy/HVtf0YSEGBTvni+eR71l9aatA77QdEr2DQvWyB1Fm6rII59IWHoB
	 xJttQziVMNuc/HTRD2dwxskF1Kr7ErKbMlIWrMKRmSZU7OnUXZber7dQGrPwFidP9Y
	 c7EDQFkpAqKCfyZAnadYD4cZEaAwnokr/kyV3GpH8czWeD8uw2I/u5I6B56e139+y2
	 Q3BhCtqGCF09w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7F6CA60651;
	Fri, 25 Dec 2026 14:31:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F2C8266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:31:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9155460651
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:31:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xGZFoxh681Ri for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:31:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B0AD76064E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B0AD76064E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:31:41 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B24F81A1C08;
 Fri, 25 Dec 2026 14:31:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 807D3602EC;
 Fri, 25 Dec 2026 14:31:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 242A811550051; Fri, 25 Dec 2026 15:31:37 +0100 (CET)
Date: Fri, 25 Dec 2026 15:31:37 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Christian Stewart <christian@aperture.us>
Message-ID: <ay5-RocXcdgJ-I-G@windsurf>
References: <20261221170559.2162681-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261221170559.2162681-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/rtl8821cu: fix build with Linux
 6.6.157+ and 6.1.188+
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

On Mon, Dec 21, 2026 at 06:05:59PM +0100, Giulio Benetti wrote:
> Linux commit 49a78b05d5ca ("USB: core: Use device_driver directly in
> struct usb_driver and usb_device_driver"), included since Linux 6.8,
> removed drvwrap from struct usb_driver, and it has been backported to
> Linux 6.6.157 and 6.1.188. The driver only checks for Linux 6.8, so the
> build fails with:
> 
> os_dep/linux/usb_intf.c:340:17: error: 'struct usb_driver' has no member
> named 'drvwrap'
> 
> Add the upstream pending patch that also excludes the 6.6.157+ and
> 6.1.188+ ranges.
> 
> Fixes:
> https://autobuild.buildroot.org/results/6c7a2e9374fcb85a01e45625c0e7927ba3fc8c9c
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
