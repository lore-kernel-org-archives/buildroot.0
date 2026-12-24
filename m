Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96294606A33F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 21:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=s6zuSe6O
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 62EB440505;
	Thu, 24 Dec 2026 21:04:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4OANx3OB3-dS; Thu, 24 Dec 2026 21:04:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A21054052C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798146288;
	b=TSnPEbe1lwyaW0cbiO1epB0ql185g8fwslxz+xZFQEQaNWeFYVdk7nO4OQnNQPp/c7Ra
	 IB924fuM4Jou8GDnv25eE0gq3ZCzAVanr3frQAcFOCU8d3H4hFYg+FnYCDCDfMrLhtvdv
	 y4w1GLPn1R/NqcM0cA5D41xIILA4vmhnZoxJX7mhPDvh1CSD/7fWecKSZ98X90LnKCYqy
	 fuNZt2PCe8rO/NdBJfpv3MzeH5FgQ0rfV+d5Z4/Q5OvCRizXXBgwd231/U7HjqC1Eh3e1
	 juRPAVCJmsbLaeXqkRn+OoY7rvD4jsrpVnWpxEVEThCBUN/dY4m8mFwPG8zsHHV0mIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798146288;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=fA98DyBRJp+2Y09cwaJFdovaO462tID2bKZGiJcnC7s=;
	b=gPUjTNvajdGbTd3yB32TNOMAbALLycjbU4sabz6KEcD5OXJPY5IUxeISysFzqcJLH2Fd
	 xJvW7IV/77MFIG2TilYym1bliJ46i4RAhWJ/H3tWo1XpZp2FhG3J01dwh5ic8QjX4SVwO
	 oMblnB5KTcRdLPlmQQL8PrJabvI4V1JKbfGJ+qohBKhjlH3FIxKX/9kwrFU7xZv5zHGkb
	 zLelYbBOG3jZ/OOx5hRaOxZvk7X/APu08AGLWD1l65a+FwX5vg5XXXNKisW+BW2oxNclP
	 DlfYsd3gEHiPNbVFzWHplmuDUzr7kLMWoOQhLq1F06eGrOdCc0MgOAxoOaNSCYl5RlA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798146288;
	bh=fA98DyBRJp+2Y09cwaJFdovaO462tID2bKZGiJcnC7s=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=s6zuSe6O+U+0uzmd1vOhKx8uJtyLhmC93ZOVZJQNA4Q/DL63Kdy6mqkkpvOhrhoVx
	 03/VbLT70DPi2HICTCoIMrTAntHokZJemH7+lh/leN+RFx6tru7V1/estJg3lUO/3P
	 AinfRgSEUgWDbW3UqWNy4wcSYd2cXUW/wjK4wk7WWte2Bp1ni+LJsXWsdotn0/EGg5
	 enbROud2gu8+ZWWFxF6lOCNR26t7oficV5WLWgBTi0s54YhJMbFcO5cBLIBjJFPB2n
	 XzFyCs9cohG9gVfPNljf1FsOwBcltbx2w93VKfDXXWG7GQEtR2FvVQvQwR9YQTI5ck
	 KN6zYXBDYOGkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A21054052C;
	Thu, 24 Dec 2026 21:04:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CA33F75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 21:04:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AFBEE4019B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 21:04:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rBkZqtXs7TBr for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 21:04:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8062D4011D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8062D4011D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 21:04:45 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 3C2F25FF88;
 Thu, 24 Dec 2026 22:04:42 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 24 Dec 2026 22:04:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 22:04:42 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
In-Reply-To: <fa9ef58ef8c96935ec6bfcaf615471fbaf967410.1797091880.git.giulio.benetti@benettiengineering.com>
References: <cover.1797091880.git.giulio.benetti@benettiengineering.com>
 <fa9ef58ef8c96935ec6bfcaf615471fbaf967410.1797091880.git.giulio.benetti@benettiengineering.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <72308f136108ce2b33a50924f9b7aa11@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/3] support/testing: add erlang-jiffy
 runtime test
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/2026 17:33, Giulio Benetti wrote:
> Use jiffy from the Erlang shell to encode an Erlang term to JSON, to
> decode JSON to a map, and check that invalid JSON is rejected.
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Series applied to master (with minor changes), thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
