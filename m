Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DBD606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=q7DKqAxE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4C8D480C36;
	Fri, 25 Dec 2026 17:55:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WIYFlc9ODyfE; Fri, 25 Dec 2026 17:55:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 69A45809CE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798221318;
	b=HXw+ck04Sd748sDJSztXlqY3kQrA5hCSyxXwCZIs0CBcsd0JAldcLTSQNfnoswgtJv2M
	 Q9lW0FiIXtpQD8ip95HbGTRSvbwCGKtdEUbTweKubPFp8jpVLzjnDG00RONLfvmlcpFUu
	 aWa96u1UlIOyLcKwON+sZ7gj55oaKRMZTlxZ9sEKOSmo7ZmxkF8/PSTzVG2iUIl/4AavK
	 tzToJJGqN3MZxBtlnEUAPpVvdO79DJvLcSOP+VgTGH97G+BZG41hKhqiGkBFSmp4pXHec
	 DKNftUbjotbwSVqGEox10dfFczWq7K3VDB6sISfNPM2eFu/ygIZ2IsOnOPmd+Ttwvaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798221318;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QjCdvKLxa9rW+QVJqsukJpXwSTwQGjPCAnQ/CG4sBt8=;
	b=YzC99SO/ZcMrcyDMQb47wkrWCJmM+lKlUDWmWuAhqgFOCacQwrutpJB2n3GxgxsDzyX8
	 TDW1bqkPCrsbGfJEl2QNHm8KSIO0C2pALRddcR+W5VTstGji5BEcSRJ5KpfK3y3T2E86L
	 vD+eKMYjgnUvIoyHQafmuOFqnq1qQcJJKf5sHxH05PzRgQlMOKLzL5AXt5/nNwagFUqq2
	 TZPzzIealvUMKxbVJdnIMR0TkY6zXCmYLVzNr8ikYuFzS2qaNbOgsK2NmGKKvkxGaQ0fp
	 McSFFyRYygG0MeNbFJMHHqY3JojvHdXCONb0FQmdHUuSEw+nicCszHKO3BK+HZmpzcA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798221318;
	bh=QjCdvKLxa9rW+QVJqsukJpXwSTwQGjPCAnQ/CG4sBt8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=q7DKqAxE/SxBJ+DxDQErVceWZuJlOYGJ5WYfLlu1onRaqpK+gV/1rgtQs14xz118q
	 Zu156EBP3hgDgex/fGIiySW3cJYljTBbDDy9UGsC6gmGWpQFo2tX2XSqlizHBt1vdJ
	 vrA23cZBZUNucURQt974ZloTI6fgdT/JjzyikeohepoqAeuryjkDjajJRbDZCd3LCA
	 5VeNcMQazPoGDpp9lvC4G45RtMnt/6CDZ3hDQB4C8M9t5+o0Pe9LirOqPUEXqsmUmn
	 nyZ+bYT2iAn7Y0IrOHAdABp6MLOEpNT/2llqCvaL9ix01ZGcYmQt+gAUlb4HtQj/bZ
	 BHBfzPmY0r0fQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 69A45809CE;
	Fri, 25 Dec 2026 17:55:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 678A23A4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:55:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4D4494056A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:55:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Blcz9okokWul for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:55:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4A95840518
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4A95840518
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:55:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 37AB84E41ABC;
 Fri, 25 Dec 2026 17:55:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0D265602EC;
 Fri, 25 Dec 2026 17:55:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F1F1D11550051; Fri, 25 Dec 2026 18:55:10 +0100 (CET)
Date: Fri, 25 Dec 2026 18:55:10 +0100
To: =?utf-8?B?UmFwaGHDq2wgTcOpbG90dGU=?= <raphael.melotte@mind.be>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 vfazio@xes-inc.com
Message-ID: <ay6t1MMb9qQhpa4S@windsurf>
References: <20261005154047.413898-2-raphael.melotte@mind.be>
 <20261028161447.330533-1-raphael.melotte@mind.be>
 <20261028161447.330533-2-raphael.melotte@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261028161447.330533-2-raphael.melotte@mind.be>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 2/2] package/mupdf,
 python-pymupdf: bump to versions 1.28.5 and 2.0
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

On Wed, Oct 28, 2026 at 05:14:43PM +0100, Rapha=EBl M=E9lotte via buildroot=
 wrote:
> Release notes:
> https://mupdf.com/releases
> https://pymupdf.readthedocs.io/en/latest/changes.html

[...]

I wanted to finally apply, but there's a conflict with a recent patch
applied to python-pymupdf:

Applying 0002-src_classic-fix-build-with-SWIG-4.5.0.patch using patch: =

patching file src_classic/fitz_old.i
Hunk #2 succeeded at 6811 (offset 15 lines).
patching file src_classic/helper-fields.i
patching file src_classic/helper-select.i
Hunk #1 FAILED at 232.
1 out of 1 hunk FAILED -- saving rejects to file src_classic/helper-select.=
i.rej
patching file src_classic/helper-xobject.i
make: *** [package/pkg-generic.mk:239: /home/thomas/projets/buildroot/outpu=
t/build/python-pymupdf-2.0/.stamp_patched] Error 1

Could you rebase and resend?

Thanks a lot!

Thomas Petazzoni
-- =

Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
