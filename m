Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3863606A32F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 09:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cMhrtvoa;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=Yrk221zf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8498140DC2;
	Sat,  5 Dec 2026 09:57:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vCbT87FQ_omJ; Sat,  5 Dec 2026 09:57:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 27AE840DA6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796464651;
	b=V216K+C8Q6HsbaZU+/7PXZZPTVtEFt46GBFpOhQK2NaAPwATAw3Hcy6pPJAc0uBy6ftR
	 DtM+cf2HVLRN0PTe/cE/CZKDLqSphj4WfOufT0v2PSdPqXkhclEB9QEMUzUSj2vrLJUX1
	 +bteNCAx9D+AlaNp2P5rSThLQ3KJR3tpoFeP9aGoeDIt4d6cvWX9kuWu+26lagKXQiYMv
	 fnyYZOrghkUtSlhYnpssFavrBkjGrvA6VPI4ukIMWyopTU1JPe6ovg2n0V0Y+Y7YGw4Zq
	 Wr90W2K9wRQ9j16ia6GFdIpBnpmW9F3/F3xt6S78+KTVQPIb9rhcp96zHf8u+5hxv1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796464651;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=jJctATX2MkUflQflsTAVGwLoJCic/p7ctU+hIBcLIsY=;
	b=VGV7Tl7bb1G9G1QGlazAh31kI9g1PTW2jzrHIYI7NQ3wZzVWLLeJ0ZlbdPrbUghFMjhu
	 seS6Z5xYVVxpUA6QaWkrk4sftseeGRvjZVd4hjx8cvicW0zbYzQvoJxf4Lsl8zLyCLkIM
	 dc4TDGGy96wp9G4YKvEXuafp0AtU0pJkTWrhofFbvG4Kb+sInEzS9+2rVZD5ch6aplyd8
	 uIld7HBaCDR0J0yM45YHsrtWiLqwlQz7x4DWd1cL95RLhPGTKCyJgRnrWOBEg8PqIPG07
	 5BLtZPL+/WG6SSuGO88/uj9Y5IoYsR5y9cVCPkxeo8KcWUNaNgs6qa/BhL+hDyeXz1A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796464651;
	bh=jJctATX2MkUflQflsTAVGwLoJCic/p7ctU+hIBcLIsY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cMhrtvoa2h+c7k/AWgD7HI2AktZ/kPy/w7ceHGdy4/OCdNwxhQbH6HdXI6GgXlJMO
	 jaYsvRNddzivoialemUj1oEijHtsArEuj0QWtiDsU6GP5ZL67hfiacUCRhSd7SiMUE
	 qGKW+yoQD2pmXDzChdMdl8kArPrmI4/pEXN/krhwmCxbwdMApYeBvk5W7t9SUidLXn
	 rynuyx561gHI5v2KdiE1yeONp6fGWGGWdqAmJR67FxrHW7PFXV3dRVu8FVdMFxCmPi
	 OddhspZ+z2ydOEshOM51jj8sltnuF36nxrCrScyxV4367xJ0Vy8I5vSRRNQ/s3lR2i
	 ToSNkaEmp9a3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 27AE840DA6;
	Sat,  5 Dec 2026 09:57:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B87D2C7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:57:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4D09C40099
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:57:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vNZjC8a2xmI4 for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 09:57:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0425440081
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=Yrk221zf
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0425440081
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:57:25 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=Yrk221zfRx9m2Q7129pFBnbbWJIl2jjxQ8gwsZGND1ETZMpequkyM/VDcv8JnQCGtZPA3prYwlzKj5YnSQMrX3caQQd4vgifJaFcjlK1VfdR3q88KBd8+LWqEACzm2jOVS5l+iC9UTWDIHnaqA7vRmBmeMLnnVW2UxiGByEDAQA0UDaiU1Z+ToHg2TG/7jwO692CV6Ypoh4EKoRnfbtof4q75ueVBn1j0RuAJ30pUCL7asBXcDhWPwZdT+2vhneV+VqdhBHpMxZy3IHbFj+AekCQum82zfZE7BnCQIzVsocCePkPx2mT/11N3N2RNDaZqt71O3pGbRQPBYIZHKyDIQ==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=PehWzd70P1b8WvrGupCKUVhVPDHH7qmxD0gVAm7l0pc=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1890412076; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 05 Dec 2026 09:57:21 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZmW8-0000000B4rD-2Iua;
 Sat, 05 Dec 2026 10:57:20 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261205082257.6748-1-bernd@kuhls.net> (Bernd Kuhls's message of
 "Sat, 5 Dec 2026 09:22:57 +0100")
References: <20261205082257.6748-1-bernd@kuhls.net>
Date: Sat, 05 Dec 2026 10:57:20 +0100
Message-ID: <87se0cjbi7.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/kodi-pvr-zattoo: bump version
 to 22.2.4-Piers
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > https://github.com/rbuehlma/pvr.zattoo/releases/tag/22.2.4-Piers
 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
