Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F38606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 21:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BIgfwXkT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4010C80C0F;
	Fri,  1 Jan 2027 21:21:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BO_zNJXbZc1G; Fri,  1 Jan 2027 21:20:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AD9F580BCC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798838458;
	b=mjVahwGSz7k0KNAWKXzpsx4TsyqwNLnRjS4rCNqqknFu0PbmFk1xkgt06vbqemrRL7eB
	 C8TGk+uT5yus4uWgJoA7Jmun1QhxP81FwxRnHQvcYitoS9rz8S0Eqfu3rZGc3lZJ3jtYw
	 L/X+VUOEofMFM975ZeE7AY5CT9f0D8Li8+x2n4fK7mgf/kqMJS1XUI0UX20UZrplBilIU
	 cQ+Nv4LQ0/jFqi4AYOQpHWE6bic/lWHCwpNw+vOmEszRZw+jGyhD69wjGl7PSvH1L5/l0
	 jHC+l55VLGVPbYzO61bIzd1ucipON2/r5UikPQ+T55P11uhWgtE3zBEUqirZQxVkb+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798838458;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=0G2SYE4gZ7aGSOHVPrFwpcADCfVpLwc5FGza2Wp9Wck=;
	b=ISOi4VQfor878PQ+UOeUVGpNsAAjxmp2lHM3YIuncal2EXVtIJAiPPubxXRASiYZq2ow
	 aSHHPkasXv6zmbViEAFA2Qhvpeph0S68dfnk6GLRNPgIKbCXNIYNIERWfYVJqql5ZWO4H
	 yA+mFPcS7JI5wSWaTLCIUviGyWZwled3+RD1Xy7HOC8tvuDlo62aNW4vqtdwB2AbN9rCi
	 Jgm2Z/sOsz2umuzx4dvRylTMN/hrUwUZEFS/aXEFrdToYx2mhF72FSvSWCkAi/7FZNp6S
	 dwbdG7vaR6fVeU/ccQ2evzXGDpIa45/1kEvDkMIZnyocvvQC8MIDC6pVxd2IfMCbdog==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798838458;
	bh=0G2SYE4gZ7aGSOHVPrFwpcADCfVpLwc5FGza2Wp9Wck=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BIgfwXkTIE1zNkiGpZAJr5rQICQb72gARHYDjGCkcf16q9TDBks2EV4Zuk/GxbujQ
	 lUpIKpt608y9JqEApb9JjdX7/zIwq9eFdRdcmdZTvf/nN6dFeyJlfi3RuemkF+toWW
	 NHednqaPuu9J2obAOA26MfvEH5q4sMi/dzN7JfNQ1TfTbxjajmQvdf6Ce3fW9EElyQ
	 3yat9tmDXRJdLecBoMtEnVMzIBDLLT6yJWhRqL5piJr/y6x7WfhmWN/i7Wl13ejy99
	 N/ZEC5i1KOV/MHmHIxLijrMjw7uVMd+SKST7CTUhwcdwo057+3BADdsvRK4i/mj2W3
	 1xxaunN0MWPOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AD9F580BCC;
	Fri,  1 Jan 2027 21:20:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C609960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 21:20:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3E91E400E9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 21:20:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gKSbLmaHhIMD for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 21:20:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5AC0240076
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5AC0240076
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 21:20:56 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 6ED551A03D5
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 21:20:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3D147608D0;
 Fri,  1 Jan 2027 21:20:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 53D0811550051; Fri, 01 Jan 2027 22:20:52 +0100 (CET)
Date: Fri, 1 Jan 2027 22:20:51 +0100
To: Baruch Siach <baruch@tkos.co.il>
Cc: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
Message-ID: <azgYEC1wasmSAXk2@windsurf>
References: <20261115174621.3986836-1-bernd@kuhls.net>
 <877biedj40.fsf@tarshish>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <877biedj40.fsf@tarshish>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/strace: add optional dependency
 to ncurses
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 08:50:39PM +0200, Baruch Siach via buildroot wrote:

> > Configure during runtime test finds ncurses:
> > checking for termcap.h... yes
> > checking for library containing tgetnum... -lncurses
> 
> Do you have an idea how this symbol test found ncurses in CI test?

It's because the CI test uses a Bootlin toolchain, and the latest
Bootlin toolchain (version 2026.08) have an issue: they have ncurses
in the sysroot, which is very bad. This is due to
d98e15a3639d9758ab3223f0a6de3a94d506e6fa which incorrectly pulled
readline as a dependency even when only gdbserver was compiled for the
target. This was recently fixed in
1049e53b574df80448f9d16ccb404f592c28fbd6, and I'm currently rebuilding
all Bootlin toolchains with this update (and other updates).

Due to this problem, ncurses was in the sysroot, but not in the target
(because it wasn't built by Buildroot, it happened to be part of the
sysroot), which caused the CI failure.

Regardless, Bernd's patch makes sense, as we always try to build
optional dependencies before the package that makes use of them. I'll
rework the commit log accordingly.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
