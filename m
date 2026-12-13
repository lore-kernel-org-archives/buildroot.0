Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C2E606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 20:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Nwl80BKK;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=JdVXgxpO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C1F2B40695;
	Sun, 13 Dec 2026 20:57:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mULn66Uzhx_0; Sun, 13 Dec 2026 20:57:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0023640675
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797195433;
	b=N2KBLUNPLcgM8IwfgM4DwfJKsLviDoRed53PTIMNKorIMD9ejbaJK84BapE76g4v8VcZ
	 JJSRtBL3sx0bzXEGi42wfpTQd7LbPjJ/h2+aslW07Q1sPIBNgr6TN4VEv02PsI4tiFKJx
	 keUU+4bvWJSRsQt45qoKAdnx2ix0yF6yl5YxBhhej1uWEmzMPtCm4foEQj+bxKqIEt8T0
	 otO2XNQmOD5VaWuPZX1o/2kjtIvlpaf6KPRzsHM0DC1lZVe6WaKOxu+nhn/2sAERExKZ/
	 BsEI6vfLCHygQudCBAZLyhJSpM/ScRKzel3TFsXTW9iwZVovW4TuydQmVugBmvCtU3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797195433;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=cKGg/M8ij8WbrAY2jOeQK1veXH+Qdpl/XPJGo+Zdu10=;
	b=oFVoy+81dQ4RQMUNp/OSDA+U9cySlyCQyKb3OiVE+u5Lm3yPiLepNPGGesucAInQEMyN
	 QdGnfifqNYS762UvFD7UvtS7qkpR07wf7KpQNidogeRGUOZlPjDpkY6NUxbQ9qFOHtQjJ
	 LCBARLs1fpNQqXlNjrd847j39dA9Tn8Vm1BE5+VYP+bp4gLA8i2o1BG4LCe8ZsLcsx3nL
	 SnYJnKJngo0dER3fx1JiteG9OZn3n2wLHKiOv9q76WFOPB56N75WSIzUHAosFXZqtcgiN
	 /cCUBh4fRToYjbYO95iUwO2FAESL3l/repfTeAl6hgoRln0oddeaqAyZliWpVjlEQfA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797195433;
	bh=cKGg/M8ij8WbrAY2jOeQK1veXH+Qdpl/XPJGo+Zdu10=;
	h=From:To:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nwl80BKKFEYbJIEwEqEFOwquqf0aUgAvkCdkjhx9tGxdBwv1RDjgBAyA2KDpOYaMX
	 rXRSbb/u1Md2fAv/cDv1ZV6Nlxz8GrRu5QCMj+a3vqORWfFzmRagqqxttNNlvGKRkC
	 3VK9Zso6g+/VZOXHJ0LoeUp9qN4yWB7BTfTa5+PLtU1mACB4ih3rTC5LA9qB2HC5iY
	 fl7G67Qmfp6h1OQD99owK4aEW8rRDQkaTqpJIUK9+WUYbfLwxlHdri/nWTcdPw0aji
	 gcvy8THUNq0L6yJag5SKiiD4GNwBPqiDAz5MU4Vd964+7MQypqbSvgF74rcEqeddYZ
	 XOEqhO3a/AZ6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0023640675;
	Sun, 13 Dec 2026 20:57:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5ADCF762
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:57:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4C2BA80859
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:57:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vanl0HFp4wuq for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 20:57:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5DF0680C09
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail2 header.b=JdVXgxpO
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5DF0680C09
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:57:09 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=JdVXgxpOpyF8WXXPzgHQy/jRzsZ/v33nHYGaz60juug+pb7Bjqd/0jRk/p2+A3MXaQdTt+J+s2++64d9B8ygy9gIETyz0ywcw4rmCD60bBprscW3eeCcbDe8subczeUF71zUZeUjYQiWAJyhYpAzQh06fCg10emc5sI98zC9fiPsvCYMYp1JbG9Sw2MSAp0fE1kWYi2tNDg6an3HoUV8b/olsWoLYnmt3D+q7GQwbnazThm0g/BKyVNgHH1Lz85zaxQEgfI6YsBmeoO5ZEWCJ5Q0ajiTJ9AIRUW3JjHdAou2uIxvPNJn5RrzOVfql3gEs6heESOLERLlClgZfkIdlw==;
 s=purelymail2; d=purelymail.com; v=1;
 bh=D7CSZeDhy55TbYecRzzWMrc0SnSjRN3lf9A2PXyoZOs=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1262776619; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 13 Dec 2026 20:57:03 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xcqcw-00000000qFN-0ERy;
 Sun, 13 Dec 2026 21:57:02 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Yegor Yefremov via buildroot <buildroot@buildroot.org>
In-Reply-To: <20261210105350.559263-1-yegorslists@googlemail.com> (Yegor
 Yefremov via buildroot's message of "Thu, 10 Dec 2026 11:53:50 +0100")
References: <20261210105350.559263-1-yegorslists@googlemail.com>
Date: Sun, 13 Dec 2026 21:57:02 +0100
Message-ID: <87fqw0hpb5.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/shairport-sync: bump to version
 5.8.2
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

>>>>> "Yegor" == Yegor Yefremov via buildroot <buildroot@buildroot.org> writes:

 > 5.8.2 fixes an over-strict check on the session setup stage that
 > occasionally broke sessions, and includes the <stdlib.h> fix for the
 > tinysvcmdns build, so drop our patch.

 > Release notes:
 > https://github.com/mikebrady/shairport-sync/releases/tag/5.8.2

 > Assisted-by: Claude:claude-opus-5-5
 > Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
