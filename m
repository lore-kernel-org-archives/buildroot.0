Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07CF606A321
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YZVFNnaV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 82CB840CFA;
	Thu, 24 Dec 2026 08:52:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cIrc-HvOPOLp; Thu, 24 Dec 2026 08:52:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9A66340D18
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102374;
	b=G2NfAg4+EyyyYc8BqR5C5D4NkFiKoEc6yeIQFtlDrzxsjeGX5SXKq0TzMpdgtbqP2+i0
	 Z7Tiu87FqDd7vQS0B1zooApCJCR2jpH4LKeevANUcJfT5l7Wm99AC7xQ2t8twQwzsruG8
	 kxALCpgEwVSXPqEM9n2Cg3b9m/4B9h4EaGVEle2ShjsDrzAQ0QVIhSlNuKo66EXyH1XZa
	 mcpf8dY4XdnC6PL40I8Hl3g9SuIDtsZJM1YBeUOUa/j5PFc/DgpGehFyTC3z9nSOQR/v+
	 WEKRRYuvF535/IYlwlrDqqIYgySP6/lWX/YCh7z/okjK74KyhSPwXxMvKH/SyLOYP2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102374;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=S2tzD1+c4AClSKCCFRFOaGlA/xfXo7n8k36PWDgxhaM=;
	b=GCIbGwvmPe5Z7xPokGN60WQtMwEiV78pgQj/l0RkO4KS0OpYOp/MrCKjdQjy9y+3n1S6
	 2RK+89czXHkL/zb0lKSQamvvJ/khUML4SUWc4iDajaZXeXnDzztpwH1ErEXBDl0iXbUjG
	 4g8mW2bq8FnO2/CGNPqMJ0EsZoiqphHANds4vRMnZFxZhp2cAePr+Su9bN797z/SVn3ez
	 WWomfr+bF69xtt7kZuELk8ykb+b4Sn4H46e2v47FknPK/3gZQyE0fJCectLYTOJeUCKOK
	 /hYMUZpqAigccaWY/2R/G4WonQPno7gFsE1P6rpSfV2ilS2L5VyTlL2OuEPkCTB9ADw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102374;
	bh=S2tzD1+c4AClSKCCFRFOaGlA/xfXo7n8k36PWDgxhaM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=YZVFNnaVNndopZaedrkgKUxk1nnAe3m4ZneGnPV1hs9PhstBLNw8/+JR3jhLHeb0v
	 hUlJhF/uadPYbj/AFc/sPJGWn5GMu3vo7BNgl9maU6OiM/ZPAidzMuaSeFBRv+OMSp
	 Er+OYtxJBMH+KxI17PwfXfn8brY8jUqiznwadWz/s/KjEgepU3XCLTpap53LapPuaY
	 V+Zu9OLzyQDzEltsHQ9MELkwdLCqqhomYrAVm1E5f3An23I50SEI7YzqGBXjO/M2Yc
	 FBxUDjpmLiUhMfl/FJe1r2xa05FmM3zJURtxfoGv7k6CsIO5l+nVvF4xhikxFlb489
	 zkTMoSN7sKVAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A66340D18;
	Thu, 24 Dec 2026 08:52:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 066402F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:52:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DFCB740D18
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:52:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W44uIfJ2kExC for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:52:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CA3F940CFA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CA3F940CFA
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:52:50 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 8D5424E4194F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:52:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6305C604ED;
 Thu, 24 Dec 2026 08:52:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0F5BE103C0F9C; Thu, 24 Dec 2026 09:52:45 +0100 (CET)
Date: Thu, 24 Dec 2026 09:52:44 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>, 
 =?utf-8?Q?C=C3=A9dric_Ch=C3=A9pied?= <cedric.chepied@gmail.com>
Message-ID: <ayzdWQ0YCSLeokJQ@windsurf>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
 <4c7e11a365684432fbfd9b49f8004d23fad0c6c0.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <4c7e11a365684432fbfd9b49f8004d23fad0c6c0.1798058051.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 04/10] package/znc: fix build with LibreSSL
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 09:34:39PM +0100, Giulio Benetti wrote:
> The OpenSSL 4 backport made common_name_asn1 const. With LibreSSL,
> ZNC maps ASN1_STRING_get0_data to ASN1_STRING_data, which requires
> a non-const argument.
> 
> Preserve the type returned by X509_NAME_ENTRY_get_data instead of
> adding a const qualifier unconditionally.
> 
> Fixes:
> https://autobuild.buildroot.org/results/9c1b95fe6a89dafa547673f56af06c2c42f34c7e
> 
> Fixes: 0adedbe86909 ("package/znc: Fix build with OpenSSL 4.0.0")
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
