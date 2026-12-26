Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF9A606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 12:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QMDpb6PL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 845C980970;
	Sat, 26 Dec 2026 12:38:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4Tta8ic4LXLg; Sat, 26 Dec 2026 12:38:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D93A080972
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798288682;
	b=FLsqIUAtMW7PXZjzfCzfhUjBloL+EJFh6wUI80xi+QZqCDuElkJyrTt1cQ4fos0oGg6J
	 VGu8gpkY8Bs+NyIKZ/OeMYEYU8WMSeqNuehP5xb9LGc4W7feDDqr5mOTsuc79nKHREYp6
	 gSkn/nkACU3yVkMrINKnc/BatHW4sNN0lacC1yC8pYZS9L9MmQvseCyMDmfCao4SfcGOq
	 qcjIw8xi+/Tokv4X9x9ABei2VYI7bPt0yILXDpaz1eot9TvDni1fdR46UyTxeRETx3VSP
	 U4DoahmauwI10hQllVPSMi4bb+3BMRxrFM4nPLaQ0jL1hgqjfnxUmkMx/OtJPV/Sm1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798288682;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=MMGvuBZWQz2M0kONNO/NzjmZJlMB+B5CnF31qq4crBw=;
	b=XTAa0jG4EIA/Tj8LbjIbYHcMOXyX+IV56GSIyEUT0gR1uJJ1mAdZtozuxzZWuS/Ogxu+
	 Xff37JT/Lr6O3Gjb7A2rXZbkndyepkNU4eipl4SQPfJUWQhup4s59wtZVJzWGZZVA1hou
	 DzR2pb4ydEz+LrDqJ/JFeBBDd7yG1qB6MSN6WiQCE8jb+YdkgbhVTFEmPZdLmZk7g/f0Z
	 KRxmHYJCt6cTUuX/k9JWEnh0ADIltFGR94vZGe9A1zRmiCmpaKmr1aUPz1V3TqPe+d+4w
	 eWZt8wF4z4zV17exjsKDQ6bfU4TWlCOBnC1PTcjiBqoLTpeuwYQc6pHbHE5ToDZVtjw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798288681;
	bh=MMGvuBZWQz2M0kONNO/NzjmZJlMB+B5CnF31qq4crBw=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QMDpb6PLSQB826A7m8jr7ocCPDMqyiZNzlCHiqomR8DCrml8ggEpfS4wm7tWSjllU
	 fvnLDrpvnhTmB+orDuFl8SOuZNfV2qCC9t7429J8Y4RbcxgwpYZKlsKDOXMoWIke2g
	 RFqudSRNAi16t7LT7jK2u4MHG5w186HJzIManC7G+VlsqvMzxG3wxj3T50nT8OfGab
	 L+UaAt/jzGQIk3HwEom1ahM4tZl3+EJnotQOvZgmWp3zYzciaa9uZvVl0LLWRY8zpo
	 O++XUDG3NALSiOQt2RxiAIIkXbJf8731s9XElGCMUNQER8LFQgP8U3zeJd6aMp7Dvf
	 /i7emCxYRNHsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D93A080972;
	Sat, 26 Dec 2026 12:38:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D73BB22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:37:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C861580972
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:37:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8JR7rDZQIgJx for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 12:37:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1D6B880970
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1D6B880970
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 12:37:58 +0000 (UTC)
Received: from bubutux.localdomain (unknown [79.140.117.108])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id D03182C85562;
 Sat, 26 Dec 2026 13:37:55 +0100 (CET)
To: buildroot@buildroot.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Sergey Matyukevich <geomatsi@gmail.com>
Date: Sat, 26 Dec 2026 13:37:45 +0100
Message-ID: <20261226123747.730330-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226113641.2904871-1-angelo.compagnucci@gmail.com>
References: <20261226113641.2904871-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/wpa_supplicant: do not join open
 networks
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/26/26 12:36, Angelo Compagnucci wrote:
> The default configuration file has a network without a name and without
> security, so wpa_supplicant connects to any open network it finds.
>
> Remove it: the user has to choose the network.
>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Wild that we had that for 14 years somehow. :D
Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
