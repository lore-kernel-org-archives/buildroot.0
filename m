Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B735606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 09:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rBZsSjPc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=Wz/DTfED
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4845260678;
	Sat,  5 Dec 2026 09:57:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qtJkzAJWXi27; Sat,  5 Dec 2026 09:57:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6D9DE6066C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796464655;
	b=SbcIZrl8ILk7WX8KcaQ8emVReH+fcDU6Ii0ZCqY8zkjpR1A6sHCl2si4xL6tGTg+Anr9
	 qb4Rd6v5jG26JkKKFsvodAf9QghfVw5cIOg0WJNUqGPtE+KkczB6fffXEqGvC3c7FQL6U
	 wT4yKmYTCUcewT6VQnVjnLlFwjud4g0iEDvyHU1l0ntejKUWROwMzzf7Ktx6u1OA/a+GY
	 fOGJMX4YOwVg6CWzo86EfTuFk0b51gq92xSN7yiIrqu1acyTav8gO4PrIOuN0bFHpRBOW
	 484V+EsHIMVJW6+5kB4aWlDblezfdc8h2sAdA/KUmckoRH8uD7Jw5HcCMWuRO0khxLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796464655;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=UyW+2qik2RviPPcGnm49YXmwgyNmuBJBxSBmx++e3Xs=;
	b=sWJm4zpQREvcFBt9ctx5UKLQ0kMXeSx9A1PM0quC+Pf8DBbLLfizHRtP+eKhvHQz/7Uu
	 KPdDCnE2fvyry4Qh9xbgySD7CPCx2Yyvxw8Udysi6StXHOxeCE8VBMsjBpxZoH/1z6TIn
	 H86QPvJLYl3inPmT6NGeLLWI/vJnObqJpnSlcgjlIOhKC4sX6cdAzFU8NDHY80Is372wu
	 PwjocuIIfltddSHC2PoWdNaGEwRJaTHBgkIh0xNDOJ2dfswy0jayO0ZV+eKw37KMYFYFA
	 sJR5qm3YokWqwsdJvWjk4RPiuQX49EwPAUet3yIE8csQ6XcmMgz4NdmYOXiMkMbF/Rw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796464655;
	bh=UyW+2qik2RviPPcGnm49YXmwgyNmuBJBxSBmx++e3Xs=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rBZsSjPccVPQ1Ji7yJn2kD7JpzsG+VwTjeXKzz4+W69GZN0iQbVwL9gj0aTxgU3BO
	 00znOtdFhWiUnVE0iDZqTq3Ez5MMhH7idxRIrjDKIaMe9ujPFDlqT21Tr5YsUkrd/Z
	 ZV+tdmMtOu7tBeE3M/tnkoNKc3BW7LQR5Ua/3D5uJm9Pb0vAVeZpV9M2kdI+0//N2m
	 XMCM+IVNUH/mrzz/LZYvjbaEmPMBUXayBEcr3NhRnHqT4XAvGEMRJ5RREPkCMVtbvg
	 NhDRAovzdZs/V566Q1fGR4/6zhl6TPf7c4/XaIEvf6hpHVqV7t+cx9J0F4pwbdiOQ/
	 lih+Ljr7G0mzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6D9DE6066C;
	Sat,  5 Dec 2026 09:57:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DDCD72C7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:57:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7B30D40DB0
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:57:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pPgEjEqFr6jz for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 09:57:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8A2D340DC3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=Wz/DTfED
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8A2D340DC3
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:57:31 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=Wz/DTfED+9xfyrUO+LUwMQ5xzPyKaL/tbsJoPfJdcP8hFQj5QUhrmD4A5hiQVDjImrkko/tNwIqt9pk66lrNKiSrRsvPSp+T6Ibm6kBvDPevgYdSL5lTedfDTd42eBZcfVT52W1c+Rx58x91J5mNfIJnNXXjf23O1kCKhxsDwVRcwFdXphs4mK+/eswfHtS/3TosPSvihoH73pz7gVbOugSAvowBcYK25jWNjZiRa4gt22GxLnE+pEmgQ3j0CiZwVPHCIkHTW3WN7Ba3BkXAyB5f9Qanhc2kZ8s2UfcW5K5lbLbMB6IRg4U2kaHbfYIeDPYzHLnhxxOmf7gaeTlPlA==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=+vpzMmbgDvL/Es10D5P3aPwUFf6fPHsXmI+2MLYDOxk=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -768289186; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 05 Dec 2026 09:57:27 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZmWE-0000000B4rb-3NKw;
 Sat, 05 Dec 2026 10:57:26 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261205085752.18708-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Sat, 5 Dec 2026 09:57:52 +0100")
References: <20261205085752.18708-1-bernd@kuhls.net>
Date: Sat, 05 Dec 2026 10:57:26 +0100
Message-ID: <87o6b0jbi1.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/intel-microcode: bump version
 to 20261110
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

 > https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/releases/tag/microcode-20261110
 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
