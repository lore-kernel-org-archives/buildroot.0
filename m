Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54099606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sWTUFtct
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D935606BE;
	Tue, 29 Dec 2026 14:06:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id awfzNvybDwmU; Tue, 29 Dec 2026 14:06:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0A21A606BD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798553204;
	b=lCB+GMZykKhNNGxhsFBBMKto7WNj7de9YKrKLtcdUrKIIVtX7TChpvQdo6CQ86JjsTjr
	 qY2Lh7Q4Yj+NPqQDk+D/gZWmdOOjNDOxMGevpryFxrMgK+UYqCmeCWNR3DxInlmG4yiz/
	 GiUrhEw96ktjQLpxE1BOAMpzDOC0krNGL25h2KvejSr7N5O23uKO0Kyc/HtwuXcqWt8r9
	 Y7WddgAvW5WjLiZnEtFAjdll4Xl05hg9fGJws2oj/ip3Rw0CO+2IsuPT/9AJ0hdVDXFgo
	 hWse4aX2KfhOEDJ1QrNUmWrdJMik+SGfDhXrDCi+7at1e+MDGkpgA15jfR7RztHY8/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798553204;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=BLZvK/b9CNQHXW9lGG3IsRrYZWCodvcPWyZRBlFFVQg=;
	b=idMgPNkBjo95lJVwqujKltUVCwboLOOoQvT4RirSBtqYACiNiGbL+rW/MO5DnV2hIVvE
	 Fi3+gth5b5VM7ui9mAxJBFAULuvg1rk3gwZpJSFcvJmzR9hxIzYgsmoyj6zBalHvowsdZ
	 c2UJ3aw8/zDOXfQfE9bmeYHy+dlm7rODu3Z2m2yTuzuTov0OemPOfTL6k+tni8zewsQi+
	 8VRb7Zj8lFVjKs4N8rFK0DuDeHzfdFfwTKCiEWio7TmWWhpBLE2HdPGs1K/Bbq2Up0D7g
	 1C0gdwP720zvhcVq1ub+T+D0WH7Ev5wsHxQ5dpSBHNbNvTftFYoA5H9X4uHeE333yHA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798553204;
	bh=BLZvK/b9CNQHXW9lGG3IsRrYZWCodvcPWyZRBlFFVQg=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=sWTUFtctWWOjTjsN5ZXFQd2hBkHRAEMrxUXhHS2cOC3b10uGSX0H5QPDyXlsm8dPa
	 2mnruuAmv+LzxjriIc1kPBLNCEVn7gSwa56IbwgpW/2fKkwc07JnW8Ox/Bx2LBfuRK
	 OTIb2wmcZsve2uZxwqoldezDqvBjQclIW1eYwYc6jNFHM8BuaPIM1qmP6pfoXZ1Wgk
	 sLIKDL0RuU4zZ0ITvX7/lOozG6uQ5Zie1a798XHKZyNcIOZ0+zK/pYgR2L1yTv6S8/
	 kWuDrBaUwzBrANY8j3Fn+e0Dqt9vlmK+KP/DSYUWudz0eTuqJtR9cqB/uWQ924K2Rm
	 FFxS3c0aTBjIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0A21A606BD;
	Tue, 29 Dec 2026 14:06:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 38CF71A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:06:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1F94B807D8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:06:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mg6rprqi9YKo for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:06:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 45A4780865
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 45A4780865
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:06:41 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 30FAC4E41B26;
 Tue, 29 Dec 2026 14:06:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 062D960772;
 Tue, 29 Dec 2026 14:06:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6571F11550051; Tue, 29 Dec 2026 15:06:38 +0100 (CET)
Date: Tue, 29 Dec 2026 15:06:37 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Message-ID: <azO-T2iWhwpcDfkW@windsurf>
References: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-2-angelo.compagnucci@gmail.com>
 <azOBPeOL-cHlSzCA@windsurf>
 <20261229103754.2435245-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229103754.2435245-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v7 1/5] package/python-shiboken6: new package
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
Cc: Dylan Bespalko <dylan.bespalko@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>, buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 11:37:54AM +0100, Angelo Compagnucci wrote:
> On 29/12/26 10:49, Thomas Petazzoni wrote:
> > So the target part of Shiboken6 is not related to Qt per-se (i.e it's
> > not the Qt Python bindings), but it's some Python code that any Python
> > binding generated by Shiboken6 will need?
> 
> Yes, exactly. It's a small C++ library plus a Python module, and all the
> generated bindings need them at run time. The Qt bindings are only in
> PySide6.

Clear, thanks!

> > How do you know these CPE identifiers are valid?
> 
> They aren't, I checked and NVD doesn't have them. I'll remove them.

Thanks, see my reply to PATCH 2/5 to explain why it is better to not
have CPE information in this situation.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
