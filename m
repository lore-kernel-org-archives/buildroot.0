Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBD8606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 13:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Bz0xhq5N
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF646808C1;
	Tue, 29 Dec 2026 13:03:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UXQENoqh_x7u; Tue, 29 Dec 2026 13:03:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E26D9807DC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798549392;
	b=mUzsR/sEToyChcXOukgxBMQKGgvEhSOjSU8TpqolrXg41FhhZ/KaWu8gdJmM0035d1jx
	 8uV9ljNGfV78NDCssuYMAzFQsMJ7FWlg4SN/5GtcOBd8TJJ14HxlnsYwxLaqfB7I7/NxV
	 DWyGLCILXOFpqXFV8mS2uwFEivsRkSMlWuhADsm/+vRK+UXukTps2RtJsYe1BpXC4ivLd
	 xrybhH88NlXCVwk+57XphIZiIv03aTb+Xd3ngF2JfIbtMwHbsWlGX819axA4roxjpF45h
	 c+UM951AzZmDbnByrJc/xCiyPvg60O7MeKDWD88GqKY10syqja/ck8iXroK7YqCSXIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549392;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=HsigetfcM2rSPa7E+HTN2Ewhw3PoqAxaQZNizObQg8I=;
	b=ipHstfJ5l2GzxKV7CnE7VvwL5TeJEQnR9tC9DVrGomG6wm7Biqmgnv8uCJ8gH6wsLso7
	 zbi6oYTEF0tuH76po7kkxzw1t0a/d9jb87Q7D3MVH0qYbHeutp2r0ufTEDTYEZuZrlwCC
	 /R2B3dErKdyR29wEBNNj4U7Eku4YJ9WJR6GWm97NOy5XNPYuwhoNpJCq1hVQQ1ijCh2Rv
	 2YONopcLA4w562LJ1vKk2x3+5miLrw+MFR4sEi/GwrC0iakBYKRsYqfmXRTMKoXPeYRdv
	 2wcsTPadUvZoNUUTU0BSLbAhAXKQculT0vae895Ww38mOywodGFaeH8obVi821LeniA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798549392;
	bh=HsigetfcM2rSPa7E+HTN2Ewhw3PoqAxaQZNizObQg8I=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Bz0xhq5N/Ni9olnYzHKE/TRgi2uDFgdjmhkcIue9yBSXJC0PACIujYGxC+g5EwWhb
	 nL90rMeMfxMW4CdEnDYurfXgcXM1LiU8Rfldeg0W70a3u1DUghSJZTYC3QdV6PD6Qd
	 A95mzNiaLQzJRkWXlV9qv/+9f7FDAkFFHak27UP32PkwmwzpkVztDHchBQgaeLUS3V
	 +7P3SdUKQsmrpk/X6S98wL821NQXuvlcWo9cgyNVc25hlUmVgNmSUv34QDxnUNkbW3
	 QIii2/Zwn5k1rRj+pNKhUEFK9V4512hRVaxdViFUIU3xdvuDJPARHgAFb7s4XFlOe3
	 DMYreO0KteCUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E26D9807DC;
	Tue, 29 Dec 2026 13:03:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 12F689D5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:03:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ED029402FB
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:03:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FlXZr0SvOg8Y for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 13:03:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 039BD402D4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 039BD402D4
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:03:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 087C91A1C8E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:03:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BD4D660772;
 Tue, 29 Dec 2026 13:03:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D65111155006C; Tue, 29 Dec 2026 14:03:03 +0100 (CET)
Date: Tue, 29 Dec 2026 14:03:02 +0100
To: Rhidian De Wit <rhidian.dewit@openpixelsystems.org>
Cc: buildroot@buildroot.org
Message-ID: <azOvNFGe5h-MB5xi@windsurf>
References: <20260901071121.834356-1-rhidian.dewit@openpixelsystems.org>
 <20260901071121.834356-2-rhidian.dewit@openpixelsystems.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20260901071121.834356-2-rhidian.dewit@openpixelsystems.org>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] Avoid double-free on x86-64 systems with no
 cmdline set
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Tue, Sep 01, 2026 at 09:11:21AM +0200, Rhidian De Wit wrote:
> Signed-off-by: Rhidian De Wit <rhidian.dewit@openpixelsystems.org>
> ---
>  ...i-slot-bootname-to-avoid-double-free.patch | 43 +++++++++++++++++++
>  1 file changed, 43 insertions(+)
>  create mode 100644 package/rauc/0002-Duplicate-efi-slot-bootname-to-avoid-double-free.patch

Thanks for your patch!

Now that the patch was merged upstream, I applied your patch, updated
it to use the code that was accepted upstream. I also added a Fixes:
tag that indicates which Buildroot commit this is fixing (i.e when the
issue was introduced in Buildroot).

Also, I fixed the commit title, which should have been prefixed by
"package/rauc:", as reported by Giulio.

Best regards,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
