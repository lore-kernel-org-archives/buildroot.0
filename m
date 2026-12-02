Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564A6606A322
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 11:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Hbn4AcXz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2239A80AEF;
	Wed,  2 Dec 2026 11:03:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 34kjs1RCwq_C; Wed,  2 Dec 2026 11:03:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2FCF480A56
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796209412;
	b=P5lbOqBG5aPAnQ2SRMmJFfsyIjIJ81+ivPyMKQSiS+RzbPzgKI2KGZuUUpQgoMAEwhsf
	 IbYLZ8p2fWqepfrG2H0qYk5OLZuH8cC7HTjkNxmNtihO0zhA4hT1/XjAZDkc3UMVy/Qsm
	 ZdSo031QUQQ8PCiDT9IIevR4m8kZPI+6i7rewTwwb4eDrhKZesEW5B1jKFZTraBxvcUyq
	 bW1EaqymkgRk8+Z1LaxHnIyRUAe4jR1dW2Qs2pc6YObLgUv+IFvUnKErRVSj7HIEDPe42
	 NVLtWXcUcTCiUVA3MKgKjmoH0PWHvoAIqSIiw4bd4xKqSZ7E/r6uB4glEYHigFQG3wg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796209412;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=D5PFaig842mH8CHpi4Wy5iJUgFT6sJYiP3nzdRXIn9E=;
	b=de4D+GFvpOMUAcRq8orO/I19S7nGHgVX9llYDQK3/fZE0rPoltMzjuNd7T5FCRTMoVt+
	 17I3kRLk5dlV+5A2CgYk2IPll4f4NnIZg898DgWAx3xeRm9Dq6ITeugrh4FW9xNHb6bQb
	 slYEhUvDzKeA34nOU96nTPQ8umFQ4oGO3pvYFeW2hm/fHJ7BScIQxbVaEekqR4BL5MZ/H
	 8Dno+eOWihTMj/eSGIZt68sh4CXlDFC1aKV97NxSIBHEut98H+Alh9mdzQtqloH2kB9O0
	 VsA7aWA8C3hG4Avasuj7QyznFvLaJSnW194oXbPR+8kcVkG/BjMOq+0vzv/a6qMoZvQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796209412;
	bh=D5PFaig842mH8CHpi4Wy5iJUgFT6sJYiP3nzdRXIn9E=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Hbn4AcXzUEKEothf4JV2vALRV/avM8GLMaCKmwEIHt4quL+wawzJDB6lyjfcIgHHZ
	 +AqnpQB+ZRdei1SGdHgaFPVXMLA6pDNugqghxQ3LMAV5CErG1LG0S50jkt9MIVEPk5
	 c59nxE7d16M4GsNWXXdIEOXhrmbB5pu7Ul2WsodNHUAEoM+mQ8bvR1BDKbS3Ml7+uT
	 e5DIpjhScL4AtweOlmXRZkv2s1x2WqOU/Pw5JFDX0D8+3YR1/v6OYmMer+nWLO7M7y
	 Odwx7vzSsmXVG6d5xF1wSfwy0WnK4JkF3p0H2NzaWzgGV8nSREkLrgf81MRg2VArPs
	 x1LAmi/481r/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2FCF480A56;
	Wed,  2 Dec 2026 11:03:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BCDEE427
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 11:03:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AE34F60719
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 11:03:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pxfcv--UQlLe for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 11:03:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CDD29606C2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CDD29606C2
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 11:03:26 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796209405; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:gxQjezxVaHvMuza7vltRWl29qrOo
 MPxMJvNopDgVKi4QI5kelAebJqfxguWtIN0cWwFPc7C22iGZYsWQkVJ4xoJ0CG0fEHkW05TdpxR
 9rI2Srg1esfCh04PtfYU/I4ezaVLF7SuWLWc/yC32gXRPZYiDRj99saaIM1IADbCBcwTJ785tKH
 4fThW/mnDyRe8QqefrIWav7U7i3VCZuV3wbnyzfJKWiZY67jBazM3qPGSmo9thoe75O1cjS0mYm
 4/l6K9b+byf3nwNraoXbJF/T7mNU1XSHAdR0/My27DnFQ+DD1LA6NGiU0rqz74Kf4evj7Crf/YZ
 /oD4VNDvaflBvw==;
Message-Instance: m=1; h=sha256: Ah+vLKSdukT0Wyvc7YUDAvMvnaJGfb7vsaD8ze8Mm+g=:
 ZMhg1XrX9YSonyQh63DAG6L1hi7ZmALL3sbQSWRViPc=, sha512:
 6Vm7avPm2hTORpSGVUI9RTlpXtiy6NhQqTQv3/zuD+FaPszcdfP3BUO+F9gRwpmSBr3aBGa3scXAagObdyuyoQ==:
 95nBtqhjuJ8OcFbD/91VRpeQOwekQUnDKk+i8RCmO5MaavNnjKBHFN0++0CAPhrs6gzNaGESQk8hSpJi9XFPIw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MplXz-1yHL7Z2uez-00djzz; Wed, 02
 Dec 2026 12:03:24 +0100
Message-ID: <8c28ff45-3232-468d-b318-835dd00fef8d@gmx.de>
Date: Wed, 2 Dec 2026 12:03:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Peter Korsgaard <peter@korsgaard.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>, linux-amarula@amarulasolutions.com
References: <20261126192612.1598984-1-dario.binacchi@amarulasolutions.com>
 <8733smirz0.fsf@dell.be.48ers.dk>
 <72837f10-3399-4e96-9ac9-f428b4b7cf0d@gmx.de>
 <87y0aeh1gm.fsf@dell.be.48ers.dk>
 <e0d08786-2e55-429e-b881-af0e2d381bdb@gmx.de>
 <871p835n7l.fsf@dell.be.48ers.dk>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <871p835n7l.fsf@dell.be.48ers.dk>
X-Provags-ID: V03:K1:mOxmChjLAzOziYCXT5b3Hvpsf6wJTeCm6O/ROTmARO/k9ggQAnS
 tenxVTa7MNdvMI5up9nSvLORnSuPwJjhy7gDo0cT8J+IXH0x+4de+pHqY62M5xholrQFEVc
 FdLJkQfCl/k12pVdARIroEHgRCgJtu3j/VUClPHszNklaYwMUwMIfBBL4EqsrT/nilinJzE
 z8SPGTWlW45cwj8BxPX8Q==
UI-OutboundReport: notjunk:1;M01:P0:5lf2jZfjkwI=;P2oVvuq149LnmCMiGHCADvQn/k8
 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
Subject: Re: [Buildroot] [PATCH v2] package/eudev: S10udevd: wait for udevd
 before triggering events
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 29.11.26 um 22:42 schrieb Peter Korsgaard:
>>>>>> "Fiona" == Fiona Klute <fiona.klute@gmx.de> writes:
> 
> Hi,
> 
>   >> True. Is there any uses for having more than 1 udevd on a system?
> 
>   > I can't think of one, maybe if someone is doing something really weird
>   > with containers.
> 
>   > Are you suggesting in that case we should run udevd without a PID
>   > file? I wouldn't like losing that tracking, but also I don't know if
>   > it'd solve the problem (that is, whether the starting process only
>   > exits once the forked one is ready).
> 
> Well, that is what we had before you reworked the script in commit
> 41258a8194, no?
> 
> So maybe the rework to use start-stop-daemon wasn't worth the extra
> complexity after all?
I disagree, being able to reliably track if the service is running and 
with which PID is important, see the many scripts with restart issues. 
There may be other ways to do that (say, cgroups), but I doubt they'd 
add less complexity to the init script. For Busybox init the probe is a 
reasonable solution. Of course, eudev writing its own PID file would be 
better.

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
