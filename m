Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F26606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 12:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qEVE8EKS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 93203406D7;
	Sun,  6 Dec 2026 12:22:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nrgzedCju9Ve; Sun,  6 Dec 2026 12:22:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 897F4406C1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796559768;
	b=dHclmws6M4U+pXzwUE7L9B0FASMwrTyOEQeiYYSDrZToa01Q2XQEkUBRqnUnf575UlOB
	 qE6Hda0SHqNtDtdAJhBhyCCcpU1P1KTQPLfG/+KkksDHOu/B72UwYOqAbQ1GL/HXWOKdL
	 SMzZp+h8LQnIF97LeNJAtoY0NJObolsh0+I81/+R8hGIHQfmzMAfG1tAovi6c7rxAAwqt
	 rFKlwfECenpSce1j82mx1Y/+ESTeJrd0jM2F13647HyMO/UPNxwOWIQMEOCgNXzqzxQl+
	 un5ohxT/jTG6W4K3m2Du7EsiI2UU4R+wCt/THuhV8H2U85i5K5Oj3tpI34Ds/ObjHyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796559768;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=eT4HKkBPCRJqbVWTfyntVRt4QAFU8fWN06SCsSm8b50=;
	b=nYOoYuLHqBOa5W8YsBXz2naA2ssFBjkZHdOim32lZp8BLc+KxoVvPOkkP7fPxJQVjZJs
	 bi/6gr977Qx+lcYN0/0GCLUqrufhkK5Mi6euXW/+upBCvo4lQEguONccvdunDWjBcY+Xw
	 eSrLdUnih0EHsSRXJP/SEGpUi3E4abIGLJ7uCR0YuAPgU/vj/SDRt2QAuTu27Xt3pMuWH
	 A1oWtd7onhXRxbpRF891YJhsOTzz+Wr6e0x3sIy4IoiUeDjihDaYDs+W6e3hSm5zKfyVm
	 CRLsxz+romJAqDAxfwA6Np9HVTeG+mIgbJpvD+XNF6EJFnerSFLEC184wFAMLyhwcsA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796559768;
	bh=eT4HKkBPCRJqbVWTfyntVRt4QAFU8fWN06SCsSm8b50=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=qEVE8EKSiz9wlmBn8IcI6Cxczs/huQZkrgrPmsEwFSruBr9D2qCtMwcT25JbYHTcP
	 wRjd+fWeYxn7h/cG52p8Du2/iu2jT4rvYJ+eKrn815WwDa2m/pNJC5vG6P/Ls4YINi
	 0r6XZV97aEUQn41zRcQk7+4xFwzimnJdLbH88uPhmEklEHSeU0I2oH+oq5xQVfqOQo
	 Tqp/NNNjaTjYXyf36XkS4yLr2W6Mp5bjFIQfWqjN09nrXN7i+7OK3aE0NSvxbIYTFw
	 mMGQobHKWxj7NZ7qegmwnhKx7/u6Y/DMNkofz6MaCaa1xpkefQ6N6XHyfMoZIJgjig
	 ASpwdxmcFzwSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 897F4406C1;
	Sun,  6 Dec 2026 12:22:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EF1AB36A
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 12:22:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E02E280F79
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 12:22:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZdOuyku_OHVb for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 12:22:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1AA8480F65
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1AA8480F65
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 12:22:44 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 8458E2C84AD3;
 Sun, 06 Dec 2026 13:22:42 +0100 (CET)
Message-ID: <6674e42d-d8c7-4853-ac4c-b96b3474ac20@bubu1.eu>
Date: Sun, 6 Dec 2026 13:22:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>,
 "Claude Fable 5.2" <noreply@anthropic.com>
References: <20261206114027.1906567-1-giulio.benetti@benettiengineering.com>
Content-Language: en-US
In-Reply-To: <20261206114027.1906567-1-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH] package/libnss: bump to version 3.135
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/26 12:40, Giulio Benetti wrote:
> For release note, see:
> https://hg-edge.mozilla.org/projects/nss/file/NSS_3_135_RTM/doc/src/releases/nss_3_135.md
> 
> Assisted-by: Claude Fable 5.2 <noreply@anthropic.com>
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---
Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
