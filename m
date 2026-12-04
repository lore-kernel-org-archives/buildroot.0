Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF73606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 08:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cUBt4w1Q;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=aNqvSoNB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EDAB28572B;
	Fri,  4 Dec 2026 08:26:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EGpSYhC9pkpY; Fri,  4 Dec 2026 08:26:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E7703855C8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796372779;
	b=WinRPh0U3AeumXdfPcaIL2pZu2CDzy9OMIPabR7hypmHalkNAI0IgkWs2nUauqHDCuRC
	 kSXtf4SVMOESxmPxhHtPUkA/dIZbc5Lk3Vu/VvAjO2XpiTwYBmhsxNkjXeRvSIWymdlR8
	 TVjpvhX7FM2uX0ShNffbJcp5iZvnR053+xTfj2MHBqVv76pSS3SlwwSvZPQtKWbbDtl3U
	 oJJTeVNPDunysThc22rAjMn/FJaAMsO7Rw48bEgqy804Pz1R9zn6F3oMXYnCVmQlLFSQw
	 QZS0ct7CMYMvM51Yrq2Wl5vrhG3fUyzl6waImnkueF3mkDhi403f6B5QdS/l7B1X1zA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796372779;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=0vLUnAiQf0OxXpbaYcOrPiOlToQwg7mThUgRpNDQ0rE=;
	b=E//aE/9KGoVfvdRB24UNTcRPN8fuFa7QkqGEpGuVBphq5vn+M1pCrdzMb97WcuyiEKaa
	 SmiIeAZmNzZPrrk/JSQvf4HQ+ORSKEjZBwR6Ye2qwLlCgkxB9gAhgu6GQxHtFmgdxrzOB
	 NT+F7q7rxLS4zcVJZE/tFKSwm2Q6xXRxsJwpuZUc55+Is9ZNpAgjAuRdXsipLvxVKu6Ve
	 g/VQR40iuDt4F3/8sbYsqlXJNp3H0qNWEV6gqHY0YsT0xdu4+evwLBvulFfOvt3A9/nOw
	 2rSgA2rGyL6inpzSUVil+VpIOi9nMK8jVYuJn04IfCGsfHvU/3MRhCPGO9dQV6pvQ4A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=aNqvSoNB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796372779;
	bh=0vLUnAiQf0OxXpbaYcOrPiOlToQwg7mThUgRpNDQ0rE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cUBt4w1QL8tQI8sIwQpqwJIcCv/tKusIdjvb3jeejyYk5S5LmJk8t3WNP8iaUJDyE
	 I2jj+xUjltj3BQwIDF4/HQKfM78OErxo1aYhq2zmkgQIEZ62e6DgRCJzbDkxpgwe7h
	 uxT9qTHjlJaAfBn7woYZRdWmOpTjaLvsHNgPhUcKoOQVcHfksJ+l3ksM6RtXLrqeKu
	 Gv/zjlcMAtSMlLQDE/vgJPsirxxAx9UVJ1OIOdfILpR0eU4FLZVEmbGMyme2SKgMkQ
	 y8XNnbConzPmQBVHs0YZTxnOEPQfUZQNs+h1GlVobjZ6otYjWlxFAV4eKhDQtTbc9H
	 HADeWxXJ5VgEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E7703855C8;
	Fri,  4 Dec 2026 08:26:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C2F40325
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:26:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B5038855A7
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:26:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5mOIVyRY007D for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 08:26:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 041C2855B5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=aNqvSoNB
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 041C2855B5
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:26:16 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=aNqvSoNBiCrp+zEoGxw+Thsjj46gVdqzth4FwOuos956hMSsQBzG33Zfe3F9SWHu+RjfprAyrmx3noeTEo2/wdUg5EWrzQjgWMPV8bjmyM+GhS4ectdCoKE/PI+yB1/UQWl3FRM8HBqjkICBWMkx9GjtZ5Vz/zvsHgXeZ2KnQMeKYBouhaIlPjh3HCCayS33n8e341nRIfAFbb1fOzp3KkslmXgKulydvuuB7+X7fB6fh2cDRmrljU4h82x3zcjJMpWdhUG3P6Gd5aYKr0iPN+4nfrsizCHIHQrg6iylXUSUyRvrItI6FEc+3sU9VT06TbNmb5NAO7wwG7nHcXo+tw==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=pZIy7iYTj+h+dfk9CQjz4oIARG/gd7rYBpQUEpIoVa4=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1588891418; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 08:26:13 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZOcO-000000092Fk-0dlE;
 Fri, 04 Dec 2026 09:26:12 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Jon Henrik =?utf-8?Q?Bj=C3=B8rnstad?= via buildroot
 <buildroot@buildroot.org>
Cc: Jon Henrik =?utf-8?Q?Bj=C3=B8rnstad?= <jonhenrik@qbee.io>
In-Reply-To: <20261203132548.1091862-1-jonhenrik@qbee.io> ("Jon Henrik
 =?utf-8?Q?Bj=C3=B8rnstad?= via buildroot"'s message of "Thu, 3 Dec 2026
 14:25:48 +0100")
References: <20261203132548.1091862-1-jonhenrik@qbee.io>
Date: Fri, 04 Dec 2026 09:26:12 +0100
Message-ID: <87pkvho3iz.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/qbee-agent: bump version to
 2026.49
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pj4+Pj4gIkpvbiIgPT0gSm9uIEhlbnJpayBCasO4cm5zdGFkIHZpYSBidWlsZHJvb3QgPGJ1aWxk
cm9vdEBidWlsZHJvb3Qub3JnPiB3cml0ZXM6CgogPiBTaWduZWQtb2ZmLWJ5OiBKb24gSGVucmlr
IEJqw7hybnN0YWQgPGpvbmhlbnJpa0BxYmVlLmlvPgoKQ29tbWl0dGVkLCB0aGFua3MuCgotLSAK
QnllLCBQZXRlciBLb3JzZ2FhcmQKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KYnVpbGRyb290IG1haWxpbmcgbGlzdApidWlsZHJvb3RAYnVpbGRyb290Lm9y
ZwpodHRwczovL2xpc3RzLmJ1aWxkcm9vdC5vcmcvbWFpbG1hbi9saXN0aW5mby9idWlsZHJvb3QK
