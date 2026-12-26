Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D65606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FgZP+Kuu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kIqj13Hm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2271D406DD;
	Sat, 26 Dec 2026 14:06:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yMAR41RFCReY; Sat, 26 Dec 2026 14:06:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 61BA840713
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293974;
	b=HcD+FjcOMwl9ZkoS4iTsGpscodeiKpP0f9nVr5mbDhu14DQsnVA3juPD8HbwhYk7mfa7
	 XLKKbSFc2EQy02EdfMW3fh5CONmv8IA90mcWS0kwSmjHaaFW42K5Qd39QOJHZc6F39UwL
	 wr0B4lnUPdrQMvk9ZXpPGOnYc6vSw864gE5n0XIFrXiqVPOwc2Sy9f8av33AtdFjlRXJ8
	 hGm8tZnsud88d4W4P+xq7MiS/8R54qgrEYLcO+5Rasbg5+1A7JWYKflxIM8C57D8qg0u8
	 0Ri1c0CjlAYNbQLJGTkt/iHu50dmkfQE1uKpUcY/QQ9RSLrKgDvOPDfm8GZ4lv2/SpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293974;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=/erhTNvhkdhnLtHs8PYh/rwaST77IiDooSrOE4MjWsg=;
	b=Iv3sO7DPZah0ZgeEKP4KDYAt/sq3fV7kD7atju6a9xNYMsSNfwndTAjRf3JuQTqIRhix
	 vl38/ltgUxYyRuBz2ZW0L3Hgz8ViHckyDXPLz2ILgwOTPiUtj5csLDdjaO4JglNjFRjE+
	 HunhiVhK7apocN3NoX3h92Qi6NK2ajgdYdE5gKDWT10HjcrEuOAQn/2wUgDw/IoIp/Ahb
	 QirKaiDLvZC1s3qiHA2r1N4kUrIt+Dj5VgG9nMXlaxt9mGaPvhcd7nx585SxsRQCKfZZu
	 cmSJgSs39wgbo0UXUxXthYvO3aRbkRe9B7QtlSdhSln1r/d99E1/SI1cG7zA5BIPzew==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293974;
	bh=/erhTNvhkdhnLtHs8PYh/rwaST77IiDooSrOE4MjWsg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FgZP+KuuqbQ3NGJek/GA1cr1jPavByfurJcc0yLFsnoaKmDNvkGPbSzOdWhHXSzM+
	 jDbqPIwANpQsvKgzt+jaTuMzcFz9t2nhhlLLVNaNW+/XUMIv2wOJJ+9Ziig29Fr9/L
	 q1KIzVEsQtZFhrOqCErC1C6q3HXAl3owPDIJJ0IwjU7cU9poWP+lMMjsbhahdp/ssI
	 mW0it+DTOVyW2bbLL+yh3i5AwHyDm2ljh4QvehvNNx65AJJJDBcA2h8qGV7Uy588Fn
	 jmDO1qGgf6IoB3AK7zD4nd0GJNINpUac9YL6+7t8S+6at/iqjwOtVTD9me261eUnfg
	 jxV4/djizkrQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 61BA840713;
	Sat, 26 Dec 2026 14:06:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 05B831A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DFCAA400BD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id naZCcJmBL5jy for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 04B8440082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=kIqj13Hm
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 04B8440082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:08 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSPLx7Wa1ct6mhSPPxIJSs; Sat, 26 Dec 2026 15:06:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293967; bh=Fd3JcNFS1ZnH26qu0Rc8CvPAG3RGyTPwOAKDdZExc4s=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=kIqj13Hmo37AB3vDf7WvhUpHPONg9EUpyet92Vee0kazghOXJOkW3e2WO7ubzD+XC
 Tu8D9c4irGFxeb3omZ0nIrddzS8g+nGca6kpthkgDTLrhzfwGAGLJ/KE16nHWOy7CK
 XpypEMLZ4M+OAFGA94wG1Wgw2xWsSjxbbmYxax2kyP2y8kE83h5BK07dyJKA+3ROBN
 OO1KEwYculu/Erocqp6A+Xue0a84VTy9rr6DuvuKZ7BB7x15LhcDXowBMPZDa6rRvV
 bcQvtjtwJrPUb5pckd+xManLpKoXBhoNYHjkOVewqgWwUaeQMYq8NH8nhXYALgSN90
 wdfQFZW5x3tgQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: florian.fainelli@broadcom.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261028213744.511429-5-florian.fainelli@broadcom.com>
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-5-florian.fainelli@broadcom.com>
Date: Sat, 26 Dec 2026 15:06:07 +0100
Message-ID: <179829396702.3112765.15265520369131149805@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIO3BZB5SApmmA+gfbN9qb5cJRJCkuq2cdrCkHfIY5YGi6S/pbAq0JNXno9rJ8nUiWAJLReVrJCLgps6bU7GjosA2yUauLaIpkvKisI2H46r+H6RHFkC
 olS+DkVyrkEk03b0FieG+VG+jE8JARdrIX/uYjughxcJIwLkQWjopvu3PdK880xFpZmS6kZTysdn7V6hBHK9sGG9bETdmrRj5+vofb3v/WipWx1gOSYga7sx
 MTj4mgEHw3yiqwVhA07GPitkCCPafbYxCfdDM8lIJicKvTiRkX60Ie0Zsjo3SXvv
Subject: Re: [Buildroot] [PATCH v2 04/23] boot/boot-wrapper-aarch64: needs
 LINUX_BUILDDIR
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

> +	$(call AUTOCONF_AC_CHECK_FILE_VAL,$(LINUX_BUILDDIR)$(BOOT_WRAPPER_AARCH64_DTB))=yes \

BOOT_WRAPPER_AARCH64_DTB already includes the kernel directory. With
vendor/board.dts I got the entire absolute kernel path twice in the
cache key. This was already there before the series. I tried the
following and the key now contains the path once. I checked the
expansion only.

    $(call AUTOCONF_AC_CHECK_FILE_VAL,$(BOOT_WRAPPER_AARCH64_DTB))=yes \

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
