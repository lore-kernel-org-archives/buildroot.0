Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E61606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 22:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cI0xZqip
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5BF5C408AB;
	Tue,  1 Dec 2026 22:27:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qWpBVLbWf0VP; Tue,  1 Dec 2026 22:27:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8755C40550
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796164031;
	b=Xq99akbI0cKGumus0jBI86P+uC7EWhxhhYhdXwu5rhDcfNeFdaJdCsbgn7tqHt+6wBE5
	 LeS+oT9UXoL49vMXsXQQAJQ5yjbod8F9Up08q7ZHLwkpfmmIKrI+Lg1tK5yWnkZl5/UDg
	 0LhWNkfZWX6wKzWkNwphBv7olyIt34iNJzsgTntNRICVx7sa+OhNTjGtz7Ur5OJ1sC7yW
	 ff+jCTcSewHXeGVm+geU5p8zO8mIehRDAoKdU8tLlOMnWU8Qw1euU+V2dkEglKDEh+IS/
	 QQSt/NXsBtH4cpV+JdNrY1ATFs2azajBWVUknTIn9uusT3TIDGzzeRFyDE+ITGb33Pg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164031;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=j30o0xaGTsDqzDVAIhBFytIQAjxHQAuznnMPSioPlxE=;
	b=VUkkUOt6THNhw6SJg9M1hoc6pPizBDRyBhpvnHxHy3H+cQH6KokD7wN2xzC/ITt8UUbf
	 lZEXwe2jTT6ht+5mIz7o2VTzmooxvVpOTpJdrV5Am/psQ+b8rYsugj6ssv9tfvajUE13r
	 EAS55wSOB1pqRBBQZPHyRIFUXq6Eiz4AYqaIUH3W1Mmp/RwkcPOm2lVZ8dkHihfQ+V7iX
	 +rZDRhg27o5ti9amL0ddE20+D0d2foufUJ46z32MEuzCYKm6OFbEEukRD4sujXx1Gg11t
	 h38Vs3rQ3MIgTU/JM83QMl1GSj5j5TzoumlqABDJrNEFrzvK3DMbgP2XeW7B5LCCRxg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796164031;
	bh=j30o0xaGTsDqzDVAIhBFytIQAjxHQAuznnMPSioPlxE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cI0xZqipQuibG0YdbQCR74LGtsN1PPLu++D9wmkTFzXeqBEQ84g6ASn74Kw1eXoeI
	 e01r+oUpmxr3bCcejh05QdGRREJV1d/4eaC4FVC6FByOTDFfAOXrEnLQJfKhV8gqDj
	 swRA29DShKgKuxJOZ61b8tQBj3MOQP/QcOMCSdVY3O5tCzMcAwFzEJyzf3FZiRfb6E
	 ST4W7vKIGYQixpyAdNgxTrJscTOhHCdl2G5wQVuTumg1SSd1N+gR0BX/tNDhA7lyHb
	 wqgvLNdAdSfPH390VjzQQzCBbXB128hypIOdyD4Wvf1MIttiKzznDklMj3CbCFIGSP
	 aGLIarZP9mUWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8755C40550;
	Tue,  1 Dec 2026 22:27:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B4D5EAFC
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:27:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9AA60608BD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:27:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fMj1DRpIe05L for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 22:27:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3D4F86089F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3D4F86089F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:27:07 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 28C52B00535;
 Tue,  1 Dec 2026 23:27:04 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 23:27:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:27:04 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201020116.1873731-10-james.hilliard1@gmail.com>
References: <20261201020116.1873731-10-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <25f1ad01cffa6f8028197e1baccd49d8@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-cbor2: security bump to
 version 6.3.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 02:59, James Hilliard wrote:
> Fix crashes when handling cyclic CBOR tags.
> 
> https://github.com/agronholm/cbor2/security/advisories/GHSA-6rgc-8hxm-rj7p
> https://github.com/agronholm/cbor2/security/advisories/GHSA-ffh5-vwcq-7ccw
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
