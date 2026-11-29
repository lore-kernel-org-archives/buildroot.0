Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B982606A334
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 11:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OU8zr/mU;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=jW1SRz5d
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA8B560651;
	Sun, 29 Nov 2026 11:27:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pd3CQke76Ae3; Sun, 29 Nov 2026 11:27:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C11CA6060C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795951662;
	b=WrHUgVMWTxZek83UhWoI1x5W4RtB9mpGPFHlTEVpTYhicaifMhlbTpYYTkND9zkJj/aV
	 nq47j+foGKdggdAw+JhLCkvRcC9LwLr0K96/ocL/67tEDUzO7diOEQZEhCsFwIzgeHzTY
	 SCTPdVBYIAV+axlsPpIk3CQsFUe9YSID1g5Vjx5ugK9mMU/pkuRP+g/vncam0L0hPPGSk
	 jAKU1zAdG6lbKuPH5U+gWF+vH1cf/UH4min0veI09di1WHLfJvbMJ8uPOeX8AccVpDrbU
	 j4ZR5rsPGn50X734NmUD3gAnOXaIKpGvPy9Oqm/xKnzpXfCx6uY2SurqP5AqLAdjCIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795951662;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=meZomGBrHQd5hdUtQknKSqW80Y9YNM4oJtqe4gX1PNc=;
	b=nMJXuRwxKGSiDxfuOf3TguBX3xEt74nRQVkBfM87NfC8IaHiaYuK0AZBqB9SGtmtT1ri
	 cWyKN5tJ9nuBrTk+jYBZh/1jLdJNFdBVtEvesbILAsbHzbLiICSBHuhq+zgOb4AGQjHap
	 nrpoXw312g4G4A64xzA3lipnD5Lfs3ovgiYBqYAXeGVOleX7FoR908JuQVm9Mp9mUrlAK
	 Q66ULL7DBY/04o1XL0Wu3kdYq6uOBSGtTN9wmJwGlOT65a7LyRfwWPBbsjLwQ+5b+Mtv/
	 c9mw0+gvHpKba44KU1pu8hsQ7XN7DySkwPikqCC3ZMnSI6zFVUfJteI+RmwQ4qRHcKg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795951662;
	bh=meZomGBrHQd5hdUtQknKSqW80Y9YNM4oJtqe4gX1PNc=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OU8zr/mUfo+k+jbyn79VoCJ3UZz7AtoRZMQZjMXd4n1S0kRLnbzofuhBxoZfjZq6d
	 3j7MMyj5p4TDloOtLxuNVNhKvg7SL2L/mS1p9u0UT7UL/frr2Axd5srLVMLTct38ic
	 hvRiKAQzT7kOWJSlhhEvb0BSljC+EKfag2/oJGQUHul3yo3Mqmb9mAsTD+k+JqOrnp
	 3saHCJme6ZQrYttNJDOdUmbZhs7as0BPbo/RBHMto64mmgwXM2gVzWh68zJhgRX/8S
	 j+ZhYuYdZGx+tgREDanP8oJtNNRZD7gLWjffRJm2kdb1ssuSPgpjTrgNGG54TCCBiW
	 NvSjzoStKMGlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C11CA6060C;
	Sun, 29 Nov 2026 11:27:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F3CB373
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 11:27:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 90C364056F
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 11:27:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PbxNUNxOFwFr for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 11:27:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3E31C4056C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=jW1SRz5d
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3E31C4056C
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 11:27:39 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=jW1SRz5d7z/gdv1tSS4/QAOPFlyc2WzDmekIlAz3FcjAZkioDpfNs/rx50v2sKyA2e7BuM4VeNPZBto5311Dbrx4ZIvlxB5x40sg1pZ3NAVF/1MmZ4Dcy6biDStixWuwI88ahnqrJfJNektbha4ROoons79UXXHBya46t2jUdJYdY7Ssc1/P4xWypAVUUMrYBGbrda0+6dG28lqhL+BP8uClXFHQyD1KG1jq5OUmLmEMQ9lnglt/gBnUNyx/X8yZuzwu50Ntf5Vam8gELdVqO0reb+j/20vSLzL9ejFVYFzZUDEP/QtwaWSrsIAJkIKNsly5wBJkl3p8GU244+MMnw==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=GdKgSI5KWiy5q5lvYCN71BGxQj1x9BS3Dft/LOzBx/4=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -768471018; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 29 Nov 2026 11:27:36 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xXd4B-00000001c65-1hv2;
 Sun, 29 Nov 2026 12:27:35 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Marcus Hoffmann via buildroot <buildroot@buildroot.org>,  Marcus
 Hoffmann <buildroot@bubu1.eu>,  Thomas Perale <thomas.perale@mind.be>
In-Reply-To: <CAGm1_ktUjroLE4CHQrb8_ccpBk9yWAEkP5Bd5-+dTje6gD+nWg@mail.gmail.com>
 (Yegor Yefremov's message of "Sun, 29 Nov 2026 12:00:43 +0100")
References: <20261129032838.3265767-1-buildroot@bubu1.eu>
 <87bj78c5h2.fsf@dell.be.48ers.dk>
 <CAGm1_ktUjroLE4CHQrb8_ccpBk9yWAEkP5Bd5-+dTje6gD+nWg@mail.gmail.com>
Date: Sun, 29 Nov 2026 12:27:35 +0100
Message-ID: <874icz98t4.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/libopenssl: downgrade to 3.5.9 LTS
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Yegor" == Yegor Yefremov <yegorslists@googlemail.com> writes:

Hi,

 >> Once 2027.02 is out then we may want to have a look at moving to openssl
 >> 4.x.

 > Should we also move MbedTLS to 4.1 branch as 3.x branch is supported
 > only till 03.2027.

Less urgent for 2026.11, but it indeed sounds like a plan for 2027.02 -
Thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
