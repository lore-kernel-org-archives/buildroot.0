Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4E5606A320
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 13:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MhYO+hgD;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=Yu4MfYdR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2660D81F03;
	Wed, 16 Dec 2026 13:17:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZnXsyAmTITTC; Wed, 16 Dec 2026 13:17:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E7C4C81F3E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797427043;
	b=SvsKEXOqQ+gsvrPeZYxr0Lz/JKuikOePm2hLSG4d9w4/WsVdIQoMctG2d4OtWL5Q5FGW
	 BOM2A5idYujB8HXfb2HrGlTmFyqMLZiwwjDBYpTL9+I674J9WPYmwXLJTojOFjDmqqDJ0
	 LKZR3fdXDjnFCzPnoO5xUsC1jN9R6ANo4OD042irIunje7uewbx+V+qCJuBorJRGO1+US
	 nZ6uCMRKEb6HMhgxZi7dI95gWvMZIdbToECN+jJmLDY86oUiyjTklmmb0Bcixh3pKdIJs
	 nU6h6ikxVAMYj9bsXPiUp6FBT0xvInY/sOKYBWeiIC58rLYsVCdN/UdF733MM1SlAhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427043;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=hEGNhEon8STXHmdkpQ1OcN4RLysXLeUukHUdUJ34aNc=;
	b=RVqOUqhr6f3RmqPOFX1wPevF9XRS/gDLBXmdN7LihI93Z2HNT9eY1ur9sLFLI9X5id4p
	 kygSftvHS+ruYPDNuUc+9J9xtV7LaIuNgR/lBrwuXR9XSgHwZNFLdCI4IT9S7z/LfYfIe
	 Vdc3nDAVulS8hnUahg6oTe36CgTpkwi8lJX9jI+qLjSJh2kLiPHBpwxT+REjJgLvdNYOl
	 0XW4Dj6Mh1uQZlW/5EKuYtaeGw6+w0MrNlLReGxj7UEJ39AhwZM4HOORgeqyqacspYZcF
	 QnHASMy+H5TSc51vrN+UKbaLRknE62wxc6Fd77OVTSFU31J/HfB6gvZVBsoplsn5IwA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797427043;
	bh=hEGNhEon8STXHmdkpQ1OcN4RLysXLeUukHUdUJ34aNc=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MhYO+hgDgVNd93l2nLjLD1wEkkGWjRaF6r7CTSTfIIrWPiBOCLzJPo44mrM+4kwWq
	 ercw1bVjaHTOV3Qgdh1N8+WZqDo1ucl/30l7t1e9JKocdLC1eSxS6Jldx7jpbnn38t
	 IDpmdmM2jQBPyC0OQSixi7Gj7h6cFzxcss0tBPilVva9qodiXwDf+0d+Yf71dP6961
	 asxJhV0nxsIvsOniB52eiwoiXEjJ9ft6GL7sRLUY5Y2VOjQbJ5AWQvSAXlvap/QXpW
	 rBJjJhAFxTWGKGZIZbeXyEoJk6AJM+7yHgLW/IqgZgP6A0vcOjjgei+GEW6MoNQTef
	 3kwusWW9HXRAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E7C4C81F3E;
	Wed, 16 Dec 2026 13:17:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C834111
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:17:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 11B54607ED
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:17:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qdZrhmnuFisu for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 13:17:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5CBBB60697
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=Yu4MfYdR
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5CBBB60697
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 13:17:18 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=Yu4MfYdRCpvCQBsDdAi0jyLzY0d15RNbFbf105xphm5RKqUcgalADChDkWdhfHXc3OWt29y/Th+YOysINfMDWszYJKql4PloDBmpcyb9J7/gj0ccl5hR2azLjNZfFb5KqCJ36WdSZN4p97y2xIif8GBr/7vPoHtp9bRxJPtjSwaz0xEQbNr/sVwj0pQj2M9+H9wrrhfM9+/D9CTBsZzWg9bn+3oEoBQVIhefR26WLwfeX+IMPotrCtzBdves/WuBeZqZRyc6jK1mEhmLMHhPyKat/eCvgmmtvZ1+hAZbdYeWd2UMA1fzUTAWsR91rzUO0EiyXkoNL4Dyns0yVN3Zyg==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=WzeqkYzyi0oW/honn4wQ5JumEr8xpC6oa/Db0RcBsH0=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1749346506; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 13:17:04 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xdosQ-00000008kTP-3GMJ;
 Wed, 16 Dec 2026 14:17:02 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Michal Simek <michal.simek@amd.com>
Cc: "Frager, Neal" <neal.frager@amd.com>,  "buildroot@buildroot.org"
 <buildroot@buildroot.org>,  "arnout@rnout.be" <arnout@rnout.be>,
 "luca.ceresoli@bootlin.com" <luca.ceresoli@bootlin.com>,
 "thomas.petazzoni@bootlin.com" <thomas.petazzoni@bootlin.com>,
 "ju.o@free.fr" <ju.o@free.fr>,  "brandon.maier@collins.com"
 <brandon.maier@collins.com>,  "romain.naour@smile.fr"
 <romain.naour@smile.fr>,  "romain.naour@gmail.com"
 <romain.naour@gmail.com>,  "Erkiaga Elorza, Ibai"
 <ibai.erkiaga-elorza@amd.com>
In-Reply-To: <4bd782d4-f1ae-425e-bc72-ae026a02a790@amd.com> (Michal Simek's
 message of "Wed, 16 Dec 2026 13:02:01 +0100")
References: <20261215092107.1194159-1-neal.frager@amd.com>
 <87pkv1pms9.fsf@dell.be.48ers.dk>
 <BL1PR12MB5032F46FF044F82750A6F3E2F05E2@BL1PR12MB5032.namprd12.prod.outlook.com>
 <4bd782d4-f1ae-425e-bc72-ae026a02a790@amd.com>
Date: Wed, 16 Dec 2026 14:17:02 +0100
Message-ID: <878q1ppdpt.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2 1/3] boot/xilinx-scmi-server: new package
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Michal" == Michal Simek <michal.simek@amd.com> writes:

Hi,

 >>> So SCMI gets handled in TF-A on Versal2? How are requests from the
 >>> R-cores handled?

>> Could you answer this question?

 > SCMI is build as custom package (the same way was STLs can be added to
 > TF-A) and it runs out of EL3 and service only request coming from A
 > cores. RPUs are still using direct access to PLM.
 > SCMI is designed by purpose as library which can be at the end used on
 > RPUs or secure partition or even on different coprocessor. But as of
 > today it runs with TF-A in EL3.

OK, that is what I expected. Having the SCMI server in the PLM (E.G. SCP
in ARM-speak) would be a bit nicer, but with your move to risc-v you
perhaps don't want to get stuck on SCMI.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
