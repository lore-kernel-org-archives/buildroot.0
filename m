Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF9E606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 20:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=meC1MrpE;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=w25FfFJW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C712F4065C;
	Sun, 13 Dec 2026 20:54:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oavbs6qIKX89; Sun, 13 Dec 2026 20:54:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 82E5040649
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797195283;
	b=DljE9B48AG6+fra1qysOJkFSO2TdJYhXbrIyikrM04zvfP1ZXjXf5l1O6Zr9vNhHO5SZ
	 Kdi+mLIHdHlXkG53+7pmyQGFw46O9AcKya0vEnQcOtDbHbrte/02IrRAFJ5gMNsrFkOM7
	 xZNMM/OueoWvxJHs8mRj+/8g9kGP7q59SGZ0iuA4HG6NQ1SLDLR3rrJm5j9vjTuc6q7In
	 u6hiMdO/Z8HngIxoGiyECEKxc3Mu2D0nXQIvKAZz4de88er1mHBc12GkH/eiBLFKlST9y
	 y5Defj/DYgcoYI7elfnq+185VOtys/jkTz7g9hwgNK/IjUy48VOj0zpIFIze+i/4gpw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797195283;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QuYKlxKa7pZDIiuwNVEB/svuxTIi9PVEWquWaB2FhuU=;
	b=f6TkqkmoBkxG3vOQtl/6qjHBfkPh6O5E9KDCQGf80oYa9N1Ug3hNayx0EmKW0n5aLr0A
	 jUinYBc7TkhMziGQyE86M7w9PPktw9RMcI+UcBO4PMJTvh9Ob7Sc6yF3TG75F5GZ5Pz6T
	 AoK+4kH4Ex4NEkohU1fd788q9uFSBfUFy3md8k68m34RCrVTeF3LrT2RHozvXxinNR6rQ
	 MN+9lQuwM5S/uD95DbI5bccKfmTbQXj2GxYB1a5b6JMW8VaJYcKzViWPp6pBe/R3M91ZM
	 oYFl7lt7X/CoHPsQ/2Dbb+ItBNISZlo5fL2Yp3GVvDtm+VRo5wnKlXbuJPO9oL9ZqCg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797195283;
	bh=QuYKlxKa7pZDIiuwNVEB/svuxTIi9PVEWquWaB2FhuU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=meC1MrpEFhX4Wm03qZjKNnfJeOCyrf3o1xptHa6D8VWylwK2tN62rfE3IgLg1H86o
	 BpdBxagj0ZvUqTdHPiBvdXV2vAIMLwaaZL5A73eLltA9xtIOHGoHWWSW1rWmbAYoRT
	 XfCtTfMj3XhRJ+aCF+5YfnswFx7jPxIjM7K/Trh3Z2foC0+kUAhyPNg5acRMM6lQVP
	 CspGJB08+DaZf85JFX5f1DEND7YTxMrcuNs/knakn9OWYey40bnfxzEuHh7WJMXkJk
	 vqRONOfsZjc5lcgLDExPqHlP1Ki4k5jkyXKxc2xS+2Gu8kN1n5jbAmfmRiyds3WNQ5
	 DAXL6QLdhJU3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 82E5040649;
	Sun, 13 Dec 2026 20:54:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A3FA372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:54:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 004F180DC1
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:54:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tnNgpWaLhU7p for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 20:54:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8B90080DC0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=w25FfFJW
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8B90080DC0
 for <buildroot@busybox.net>; Sun, 13 Dec 2026 20:54:39 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=w25FfFJW9WxZnIvAV/kxkLSqpdgh9cPuU1gYvOPZ2LlmCfNieh/2kfVewtgPCzB3d9bpIGsz/a2Hwr8/Ipg0QnTOkQj3EoRx61RpwOegGkzUb7PRXj2YgZOVQZ4dnik2QnPHcGGZwOaTYLZNAtbmwDR8QRxIGQiF93Jt7Hqm3wn2r3YXv6su02vzhWUVgKocbu7glb3Dt8hmUW8CAFD05xfXjV0VmOBEZShScuj7zmFh384UZohFRepk/bjNzhJZfvOMk6W/+/0+znBOYNtaqXwzJO5TJMkJC2PL9YHWUohrb1aSHRDZq9+cI9SyfNnNnYMtzUfTiufyYIyuB+OkgQ==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=50rPavxnvvVDKwQWvVc7PUNdUoGuznpUX4XmmVbiDBM=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@busybox.net
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1250589123; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 13 Dec 2026 20:54:37 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xcqaa-00000000pwN-1lOQ;
 Sun, 13 Dec 2026 21:54:36 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net
In-Reply-To: <20261206082237.272030-1-francois.perrad.86@gmail.com> (Francois
 Perrad's message of "Sun, 6 Dec 2026 09:22:37 +0100")
References: <20261206082237.272030-1-francois.perrad.86@gmail.com>
Date: Sun, 13 Dec 2026 21:54:36 +0100
Message-ID: <87jylchpf7.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/prosody: bump to version 13.0.8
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Francois" == Francois Perrad <francois.perrad.86@gmail.com> writes:

 > see announcement https://blog.prosody.im/prosody-13.0.8-released/
 > Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>

Committed after marking it as a security bump and pointing to:

https://prosody.im/security/advisory_2026_8112eaa9/

And adding a DEVELOPERS entry for it, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
