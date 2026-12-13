Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A58606A329
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CQvL+aNX;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=vAelo3m8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A21C380E20;
	Sun, 13 Dec 2026 21:30:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1xokwb377CJc; Sun, 13 Dec 2026 21:30:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C1F8480E16
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197410;
	b=bKTOCvhmeLXafuVUPA8fbD9yVrGieKI3ddO0OSp33fh7PzFzsQyss474JxGWJIxIoQwG
	 1ZeQKtHrkPqO9fEFqqT3GU8u7glP+/HHPyDihWveGtRuUIazRCQLLvxyUpFxsyIr46TV1
	 y2Jync2hmb8DEVkJlpJdZHxXx9UgbXZFuWyMAPomyyfQlSguxIYsBX6kINreSSy8qOik+
	 qvKrMDHKsRcQ6vXuY4/TqSHwkgULRdbZfjJW/Gwydwcl8e8abAeYZgke2bPzGtlStWr+t
	 W3nBBsUfUETMZ0bGcpOL2NqdSANa4ZsuUSt7UO8Btm21wZ5PNuHKgYE8BFLXyW2K8iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197410;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3DtYWuF9wPzagijhQ+AeUf3T17jyMNKvY9RdM6PZkns=;
	b=sbiNVHrfRYJsTvhwNx6WrMNcQ3LkT3+TqSrIVhIp4LMTViomVu2PAUv8xvAyKGBJFr7X
	 CJExwo0ABypeyTPv4W9noumJZNJGmEKOZkcJ+3yfpIeLCcGqcd2M4/IaWRDLqfpuMGuWT
	 iV69eO0+a034iaLEI2bqH2Y9RdmkjbYjXL5oOClV3wvaFxAHD8XPFP/A9ubu1TndkNbi5
	 NDbxy4IQUzQ35QF43NDiqdfxK8SCsBvblqMQbbMLa3HjPOEOtPmbtwJuVewPm7xmDgqFd
	 6x3DZAyNTJUNOnzpv8UWkS62NZpYKS3hauBezq7LVS9gAW7W8ysbCguXIUcnUdIOdkA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197410;
	bh=3DtYWuF9wPzagijhQ+AeUf3T17jyMNKvY9RdM6PZkns=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CQvL+aNXtD0hKQyBArPqHe+P3mHgA5kJeZVRiVo/psVFVjJzb7pCov4frPLF6x7YG
	 KSs8BdN4rT1v6Zkam6I8GU3L6rPKK+6IL+atueos5mVWM0/GEGtvXQNBt5CImw+NNe
	 +OvwNy/QCTrQhCkiXO2dmeKWbGl8BtowxpY6C5hOYq4EbnZDA6hGGJMn3TlpIm9BQM
	 4G1j1GKJLJfKzZMwBy0BvUxZlV8wR7IwoVdLQnXVV/clu6aiGkshQbJkrlix3GNBVi
	 qZ2f0I14u/DT0RjH/skw29QmHnx1r6FD8yMZNVlcJSjjf5sd4QR1CygeCJCdg2c+yQ
	 cr7T8KDMsNTgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C1F8480E16;
	Sun, 13 Dec 2026 21:30:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 15006F3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:30:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0674E400E6
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:30:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eG4uMgC8rBUS for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:30:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1721F400CD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=vAelo3m8
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1721F400CD
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:30:04 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=vAelo3m80XJvuUR1+yImqplc62KS/kVm3DHiMqlGeIhlF+OovRdTEmG7QsmdJuzdpz6zlE7sTbFjiIlv1m6kVpRETKzMJdDAFuiT122ZfRBIm3URaZbUpmQuczMrnk2KuULEqlg5QyBZ5ufhartRintOthr+Yj1w7T5CnRIkP8xno499dX+TaI+4q+sQlze38sV/4ZkjebglCB1TyhKOo74Hv2xLn9Kaj7Ktotupmbei8DreSKYfkOTlApyo8Nv9vUJyAaYhg94f/otWWRpAaGNXIRwL1M4r6N/iJmGMbiScSBWJtWlQlg48F9Y3pqFPsuoQiTcfxlkZHwNBe1W1xQ==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=ha9tiWFDiTWjcVhM6vwTy+qez+1QNrHU16pn3GnoCdM=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1155845822; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 13 Dec 2026 21:30:02 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xcr8r-00000000ruS-2X97;
 Sun, 13 Dec 2026 22:30:01 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Thomas Perale via buildroot <buildroot@buildroot.org>
Cc: Kory Maincent <kory.maincent@bootlin.com>,  Thomas Perale
 <thomas.perale@mind.be>,  Arnout Vandecappelle <arnout@rnout.be>,  Thomas
 Petazzoni <thomas.petazzoni@bootlin.com>,  titouan.christophe@mind.be
In-Reply-To: <20261212105004.27437-1-thomas.perale@mind.be> (Thomas Perale via
 buildroot's message of "Sat, 12 Dec 2026 11:50:03 +0100")
References: <e44949ab-9248-4011-a282-897a94f89f18@bootlin.com>
 <20261212105004.27437-1-thomas.perale@mind.be>
Date: Sun, 13 Dec 2026 22:30:01 +0100
Message-ID: <87v74weuna.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [git commit] {linux,
 linux-headers}: split hash file in before and from 6.17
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

>>>>> "Thomas" == Thomas Perale via buildroot <buildroot@buildroot.org> writes:

Hi,

 >> Can you backport this patch to the LTS branch?
 >> I think people using the LTS branch will update their Linux to
 >> version newer than 6.17. Without it I am facing a hash check error.

 > Ok no problem, this is gonna be part of 2025.02 after the 2025.02.20 release.

I take it that you mean 2025.02.21? .20 was released ~1 month ago.

 > While I can understand this can be annoying to patch on top of your Buildroot
 > tree and you might run into merge conflict, kernel newer than 6.12 are still
 > not supported in 2025.02.x so we won't backport fixes for packages that fail to
 > build on kernels >6.12.

The kernel API is backwards compatible, so there is not really an issue
with using older kernel headers than the runtime kernel (except that you
cannot use the new API) - E.G. that is typically the case when using a
prebuilt external toolchain.

 > The new 2027.02 LTS is gonna be out in ~3month.

Yes!

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
