Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94407606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 22:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IuX0x5hX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D605405BA;
	Tue,  8 Dec 2026 22:37:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ynNCZZjcNjHd; Tue,  8 Dec 2026 22:37:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 800D3405AB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796769472;
	b=KavKSGupSulGMCxD0VmirG7gtuhm3kauNnY8RISvd2VPxpHARt78cQIsRaB9jwIN84K1
	 V4nmLFYHbheBXAV8AanAPIQzt30tOPv7goYHM7StXJ3l2xpdk85q9s9G9j000wHj6vTqE
	 xAO4ft4UcGQVw5uMmdfTLQSxa4ZuNph2GUJztDLx2NLpVbbKbiJDJaflG97uygXelbNbu
	 VPIiO9vRxRHY6UnUaWGub5Iqvs/EIrG4LU7CrxdKVVZB5YxiEQuOZa6LjwFKgzUdM+1uv
	 RetOm/Fozb2iih69dgnnXnAHGe9bp7ei0NSVZu6dMNP5DTJS/WSULI8HmbKaLSuHxdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796769472;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=DUwWDKtkaDFt9Xh/oBKKzMGUVDZR31inSceDLjpQU6s=;
	b=FFxZdf5UwhbKqXhpG/csjEngx241Au8UrPGA0cu3Dv65/tXajGLh1yQMVYsKmLBGkEQm
	 KIjXI1giiQ8k4WdW50YwiZL6br+DevdwCFm+NntpIUk4AEF0YThK9tVJtj2iOjNMRkwG4
	 TzhmIfLworbo4uco45x9mhju/TPVEzsFJ+f0g/ITFDd46fUd3PaXkv8UhB8Gaqsq/lQxT
	 jkrU0tiQked4KgINaw2l+c54Diq2MDtcvlwUjzTA6c1d3u8boFFzBAq3UOUNTR+MLU6ZX
	 9oVl0JErKSLsNVF64L2ohBWMThKm8Bcd0BZzunH6wksQbn1MsivafWOAtGctA/TTCMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796769472;
	bh=DUwWDKtkaDFt9Xh/oBKKzMGUVDZR31inSceDLjpQU6s=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=IuX0x5hXeTzVd8vYkIGj7QEEHZagNwGy+nwHbzQurv9a0j7O8wesQwdbn/Q/4/Par
	 K3b1mHpw0rbcu/t+dGm7RYou+8n0pbJeGQr4qGeTg7i3b6kDsl51ovNOwQnCbYI4N6
	 Pfv810vCL8HHdEa0dm8wqQoflWK9hOoFyFmb/nWRayMAk7IkTYdEGR2C3+feuIqrGg
	 UJwxuJWW531zTsQliPw5RmRdMb7nslh8LgM60dTspJbjNpaJSnpkZGwsws/JaRC1BB
	 2a8+4kTUhUEFf/eo20rcvsC2wpZNy/pFwHq4WhSuRrSJzJGFj990+pi26LOSQbX4Y+
	 smJTaCYWVZoxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 800D3405AB;
	Tue,  8 Dec 2026 22:37:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B2C801BF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 22:37:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 98CB5405AB
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 22:37:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dfGCsSf5vYVz for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 22:37:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F152A405AA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F152A405AA
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 22:37:48 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796769465; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:TIjJtIsrRpaKTW0Oc5B2MBEgAFXX
 BoJ3sG6okCtZbXcWgU/nTHeyVAI+ANhtHaBnhIdGNrIW50Je8qRDj7eKxFWcqS8LZRS35k/wuiS
 PxiCAM8qGd3qgYD7IMGLVAQxTm2josmKdHiJU4yhNgQgVrzY+/JMxGce/xZV5BvNjK72u31N0Rg
 kcN/w7FqSl54AdXS34HJAZIpni7Nf5N3vbEouum3d/7ebyJgwJ/LRy3lON+4ZfkxdhkcxDB16fG
 Ledutz6LRToTeXUVdUu2IH2SpMzfzbfBE6ZDF4MvVPNJbaoalmzDnVnsMHfGDG36UDmCQyPvfXX
 QZ/Dz3NwW6nQ8w==;
Message-Instance: m=1; h=sha256: +0byhTct2YWPWEL8/L3cORUPUlsEzkQIZocLCSOQuR0=:
 dmPLX4K7biRsYJCe7mwniYXwKQXgKZvce5z9nv8Za5c=, sha512:
 /49NF463LbS85GQl5O1MB1ZIiz+02unUXwox5xYBCkRC4S5MFrc4UMFoSg11AI5Kx/L+7NuqNSHC7PwEkzheWA==:
 PVg16EqJ+1OAOO+QAWHSuXbxVH8AnfumCXUaF7OKhl1dHL2mKtr+vlpAt0IAjIZTMzsM32AKDmMLrMV3J3gYEg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MVNAr-1y3TvK0Ovv-00KizJ; Tue, 08
 Dec 2026 23:37:45 +0100
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Fiona Klute <fiona.klute@gmx.de>, Marcus Hoffmann <buildroot@bubu1.eu>
Date: Tue,  8 Dec 2026 23:37:34 +0100
Message-ID: <20261208223734.517508-1-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:G0YSt8aZeFLhBw56I3GWSS3Jw8S6th0O1/mlLJW1XuiFtbFPdGX
 7ZgGlRe9topnVF3ANgSaoVxxQ1Q1JyKmx3EHWg/EVQmGZOstJFguCRqBAon1Gn8Ww+LMMMU
 iWvu4/rg800u8GpyKZ+kM8fCyhD8nix6tyCf+WemoF19JHdOQjkca2fK84oukvsvxMN7k2N
 5yPWXlSDH3NjSJSGakCmw==
UI-OutboundReport: notjunk:1;M01:P0:FfsxTypQiFU=;yPX9jbzHPNW06xTL6AfJCVlKnv5
 ux52lnXQgDRzfkry5HSUkwmV52jV3UOOQAHoemOnx/HXuSHLmsa3/nH3dEyMAnTE1oVeOg2IP
 iwK4lkB+gxH+k5RnYz57ewLhNczwjqtW5+lmLhvMA4u78mHrR4cINorEAq90/Cehk+EuiKgH/
 1YDL8OD9nFrN+JaymqssmJ0Dn72SHcgoYP7UPJfWo7K9eb4/RlIET+dl+JVNA/xKzPzJJmd/c
 AlRnxZbcJA8Xh0F6X2gkTZ4+hGkXDWcbOlp0PiaVRiqv7E4ZgEOjBDkBRsayM2stqJGo0Yp6u
 xYFc7z6ZlbC9kJpCn2U0CgwkrxCvo2dEd15CIan8Sh6m9sGBV5RmDagM0AfRCVzsiwKxcuHl9
 uOmwAKsBy8sVf4V8Nad/ugornd6uAlGcuBNfvXkMQE3dT7gqu53FRhirusAGxVZiYGGtWirpA
 mN2xY12e5Fc+MzoMZaxjMIRX+9sP6vEYqnw8XjixfZVL5tnHJt1LvvZ3QhrwBKdFKMkma9COV
 gRCoimrJAvqguLz2DSzWdn03cuQl5sgXnD2MitfVdJxfRq/fac3p+NC2glXW0m6BXHfLjZH01
 gy+SOeoMEb0B1/b4FUuBQ8vXWI6gECXr0l4Q4VQQQil6PIHAU4d6Jo/Ot4hEsySf1WtUhT44j
 +jZaru4zyZ0nxdMwffH1S2r6nOv1/jf9N62Em8WLTuELZtNeeJpE/D46pGF8h+UvTn/bPZeMl
 UuOf/70BXJFAR/gT4TIAeQ/pO5Tt+imE8mMV5NpGPVq/AEXdcgQJfixwuoxGjqzK8K53do43S
 jKI35O+brysq2PqfnWfDPpFtN03jplqKxFRbztL9PMgvdiQTiV6gug3AQGKBEkeykMCnLIGN5
 09p1USEiaRhk/PuKNJ0b7G1O8ac9AQ+pRmt6tE3KTf418RcIgXe7GsCnCzut7VMYSlBwN3FTa
 WeVKBg6C3HUrQ1qvFywotHp0y/8uwVCKCjCu1fpPDIsR/fIjQPEzW3cnlgpmCXFQuO40b/KM7
 hz1NhldrrY9cY0NQg3GrqXkKfxOpxzjfAuFl1srgRjqMzb0GpMDNndQ/lskYGfGUmDMO306dG
 DlIQwYYpv5ENfdCrbFj+1I07tfBjbTe6eOKaGCm5igPN8F7t4CEIQlIMXCsCscwcC9A7gEzp+
 MpiVfEFUzhlQaASHkiSKgvc6azr8xjYxeogLsALTPT7ZlnniBWujaAbQMyiB0bbXGO62TVrxo
 aVDHsamBEIByo5kREEhRFwgTUwxgE+oc9OfR0t0gYGCfNN8SwRMvb85ZwfzqBmX4ArULJZ79U
 7PNv4wluXzI5dNRY0O8I3pgl6FZ+gbNTceTuuqzKHpMg6W4Z9tfxyO2bL17o9RlWzG5SdUT8X
 Pd6GDvRoLeFP58bmIOiKXnOK1OLoZKc50qA8Z99Cqq330Y9FDWpeBRg0osy4zXs+DJJyuXHqk
 9ptDLj+j9QnDL15hjwiob7PDi/SeDCPMUaDJUwdwsp6/r5O8iypTzwHUkeOR9tecrc+wiSIc/
 xg0+pwdfuUSn36kuutw0NcLUd6DiRqD0MlJMqknmLLslsV2lk9yU4s0vQZwENK6xkpfwHqfij
 LToLZt9bkfEVl/88VJqEoUcBueISGTpepwTefrNpvvfqvi+b/vupXO5Nfo6Tf6r+RIHY7PotH
 Hi+umfqaDb1gtThHcdokoj8mzIodCBUnYz3BkJupKdxjoRaFSEKznibICCOAEY4oo0xb1rn2c
 MRT2e7K7X2xi7VOl1YgTZoyrTwuqgIo651ZButHnltuxG+Sve37dsrfHaG15z2vBMo3XNXwse
 gyqLHxZuLUGrtWRv0uxFZaQVKfAwQc08Qzg5HVDsifkfAXSpB0vhGNwcNl4AxzAlxzErMDqcW
 dhY3a/+YOFHixZOe4Lm+O3bjwSBjb35vwz9S+em2WTu3K0gwdqdYbbbegaOW1NXZLUcfDZ2TT
 r64mEHqBSEegAMQJZIX4X2zrfoVsyqM9jdu4Ek5hzgirLHTgB5OjS97BFaZaKj/60uhd6hhli
 WWsotGo3UWagPluJhGAPzdo8Ba2j2LkkzAx8kSJDsmk7E/s0M2l7K+09JtU9s5D5/X/NwtdhM
 XycgYABLgttLwd/EyRARs238Rd7KSdRgNNEue/udId5jS3HWhRTe1FG68GCVr5YvD4OczLTHA
 IEKCcOBh2DGgnb0iHf5f0sZw0ABeT5q8v/WznPeQ7iqEzP8OiIPTIzRVlAxBfeGQwptfCnniI
 UB5Tk7hvgESwFvKKeo1R5OwRiFn4X+3qsRHxZfdmvqyxWcpr3aiCFmLf7qVNPAhaqDaBCcDii
 zK2FBnSHNyBVjmJJhDSi50ea0dxn+77B/2W++qREGxkWy1/bPk8jo7vMZ2/VmwqS9ZjJmigDH
 SoF0076lqMH5nqp9WUO+bC8S6hszNJjeLUtSNUNb6/lGOhrDdQ8In42QwxNoaD8RWZprbMGMP
 v2ktQCf1HLMu1rNhU9QIxc5AFgLYjHPqYxBjVhKowuPvuV52ZwI0f8FoQbQCcc7No7x+TwU76
 bC4J+RIO407JpJIZ7Sw0+390WDowL6DpM6+SqsDrA5ttQQWx6SodAFP6qH8dY2zEAX21MP4Li
 v2UBvhohlIShnywbNbr1iVbMfdTVHhluUCdUEjLfSCS+0fg/77UejIfDWrl6PoUmKlmQlrr1D
 eQOPBjx/xmwnbHRWviU+1B7QL8taWMJdZ8PnHdN0KniF0iaqwHI/JdUCITQILWlinJPNzyyUI
 /bvKZyuxUeCHIcqPmPiHSaN0UcETcRiGwWaFVBHZw8B1xD8ztc/ckzndkKyTL8dJaQeaeegN1
 ZSSE3khSSHrvXbLGSWnnXW7XJrgGbzYNdekP9v/0CJZclSfoyau7YN0r79Lll21s+FgB9cTC3
 GnBfOLitTHtnKXcJHno4jlUsJryrtChN2R9cN3/5LVs588yv6SEEsh+k7VZau2iWx2FuOjI3A
 o64DgbUYobcsmMmCy2chVb6Vs9jgFNdD58+tFuPT0Ybqbf8nb/xRcX8zmjwhe5MB+/VeU3M8z
 uSww6noKfpLidiIpHpTiBDhdmsOz32jkZkNM9s/+dDY9reV8nTBm7gjRuoj26agEQAmolXVmN
 TEtU5KAszY0B6eHrb+Jeguhv4DeNWPUX+7dUllscnl8Cjr81TBgNyRgS4AiXBCj0EHl1oQZep
 xGuYs4tUYOenBVK48M+gXBKTRaBJQBcJ0sKLVCex2WgQeVpen/nmzELbxY3CvVKLqYhW7beaf
 637EKWLsIPJfnZ0f7Oy9RhPChbpouheRD7D0EPGSFX5cp0j8RHncq7Z60RAElFkoVJuLArkZj
 7bpbskyxn5iqCpi/VKClziDnr8hJfsX7Q7ZgEmo2VxVPIs0D5hXk0Mw3x15b6rT9pSZ7oUsjF
 Rt+3rLBDxwbutMYKaQJL1orZSGM80aStz8f5iL7TFVejenOiisLA4hALdlzZ+39b7NRL6zXkJ
 MYskkjwRXUqZyrj4S9wcjPwmJ8d5D/RJREVmEq+bfcsLmGJFNZLTNqpZdUaFq4VHAeS1ysAG1
 kYf+3y0404Y90Py5497e2BY3+8XyGppSVnHKsjkVtBk6PHKtSmQ9usSn8L9BTet8DZ8LjW09z
 1J2m4m5XlULFnYCxN2A8Ww/bHJE9k13ClrIUqBdB3PDl/AnHoiDE6VvoXx+FFX0Yun+PXz4s9
 QUs6qRpFaU4OcwuAa+haf/gz54bOuDE/JDGSYBNKV3lGBjtvygqV5uGvBTM9DzaPJKPs7hP2h
 FdZE/CpZMlHGeQy1Qs4QsQclKc5H/fYwXfszlFYMV6MjhL86bPP97xB4hbVm+Txdu8CW2QSQA
 GIDC3KqDbLOSgkLV95Fx4BgheY+LCdSxatyHQArrv9FYMAsoSYmrnxjtc7ghK3HXuoRlRKdui
 IwIDAkcSJQLNLXKK+Wh26o9EYcDVe5S0C6OftrGOjr82IOEyFszXZ3/E0ttpMHgJkhF5gCuqR
 QGENJyXBMq7ocNHocV1xXox+chvYL7o+RHn9y98xKzclGhTGWunFpY5MBLe+u3XoWDkIjB7p+
 nQmQNNpXkxQxil8U2FI/aa8GxuHnhBvgRjjxMwD5DPxVqSbfWIRri5UvDp6P54m9kCbOILror
 PLdk04lidI6sH2WmyK1V+IQarqmbT70Eau8I1BFMfE703q6NyO10i8hzmmMcztOPnjOhcydnu
 hDioltojGzr1ZCJ2Fqp/av+9WFW9oHmvQIvJou64u1E0xqjBPRei9qJUH/Xfcy+ZApMu4ydS1
 qW4jHP1wjDxaijrxYnlyXX6LtZhhchtm7qOTGoRIAjea1sB/fF2nyzqsJaI0VuOssWvPWDCLp
 +VZ6zLy3pIh4RaMylD0DOwyVoUyMIcrv/c9K9SDNcspgj6hlSptL4rHAJURF7VJFDU4BOETvh
 XI4QsskHqr0niBnX/1oVwxDocSfFwTxP/4sXnAwL2j9UIipuBK1VFWUA45ppsB6JL9c5bCY3q
 xSQvb+xfMkJImhEIta0kZfR0APSryVWJa28LrrVY3ADM86W2E9+twnJZ/Qko7ABgu2ipsk8GR
 gf6T3y0ehhFVAl62JafZ6rRdwc6EfsRt46z+wjPJOkX3JDtpON+4zT75PZZREw16RwiEjk5B+
 zAKQEsDQw6h7FchYdq+dzbRPXA6ZcyNo02WY18XOUZmXpmVveyhMPo/41z0bEaYB3kWIsiB/C
 9pKDmBNT5dIsJgMwMdyG9F4Idll9Y6eoUte4AGYddMNSetjVJXpiuJ/OD6NXSal9YgkIp7qxX
 2a0ViOJNoOkacDeBxsgQ/XTMNbTRNC0WXD4246W0Qg+FALse3yaeE6d6kLj/6T+/XFACd0mMN
 dLmwtD0zJdmyFkl+77GBQpZY4D0tEM1B6QoqKehX56LAnmTkE/5ZG7FxsRanOA4QEFuupGbY6
 frkA8bEeOYUltNEsxaCoXrdJrk/z9jCryZdk51lvlO+6EZg5VDpJrXJPIQvxv7piKCaH/Y66d
 eIWT1KIOY0A8vHerKTyCDXkdFWD6nHA8WBVRvRQHdFcLfIWuKAVAcmlEqBhbAXZ8rMDGecQKb
 ZH4QVagUCLFvQ24XbCdyWt1WZyH/F1L8Fmf68j0u+qI/x0BiY1nL6qHurDnO3WUL40DLs75kT
 0McnqafTYWHE65amDPEMyMVTaGWnE68kwE/h0Pp3UjxiEUxOgt2/TRFqni2js5KpgBlM1TeuW
 bZEO+80js+JtHmeOKSWDP92ViYfUIJneXW0b7T9SOiRJfHdgqfcRHrlRkA71Vu64sM484hsAh
 j0RYNXTKkp9RVS15uZSoYGrw/LwoQennOLdVX8dBcQR3ax3Pjbk9Lc5bc/dRJprFd5CZsTv3b
 TQrWauxgyRc1kvtdfrsnjkkVP46Z6dJ9Rzvnx48AX+LjHMl4z7F3aFJNviLxGdpoUCIEAxos0
 9XCDxwSvJB6CcKXp5PPwEGg+vJ3VFNDcw26Ms5joqgiR0Ly+pkV0HRM4P9FxSYwjJ7/Q2xdxY
 DZG0puLMgDIenKq6eIJi1WKnNi44rBzpTcXszGylZ+c9OUnWopimYeLmfG+oV1eV+CxUF+G4v
 ip1fCr3gGV5ohb83PY7bf7/vMEZ0/veZRwvnzselpslFqmz7kKcIrzUMwlYHpMljY03zoLY6X
 VNKMKCHac1Lw/hbGOPiREoCWi78lIx4IX+XY+LrOzh8rSmI4KwZWllrbW/vwCFZrhuXhKWXkv
 +NQHxh3E3Gv/IKGaoQpm4pU3IEECBm8d9TfzKL29t6XfdG3YBdb/GB8mtrDwPU3/tLBqYgKYG
 tPPz31SAadiuL6PDZE9SdRYaj3Qx1+0nd6/WGfbvdFKuTM0S0JgsuAmeD2915PeYTP9WaNn6X
 m7gAwHOhhMNFT2bo8VNcJ9eQdbAqXQWSJRd6JDQJW4PXIIPp97wgy/u0o9d5EZE5axGZu+fAH
 lxgT7UKyobT/4qfx/B5ciYFnlrFI0c5yUkrlRcQFUaxvk9jW5ea6EWhvv7gYEDKH3nEGTXW2M
 GgnI7Oagk6Z8jiAb9bt0s+ZCJOGh/ht2IEMZOph5uNVHvqmuqDrYvnG8bwRYNhN3T6IGTq5P3
 aYEexmgCoSnYGF8RuwPLoVUfKav1zErl5YD5hB/XYVXQfpaioBsYhvFPvUpp8yyFnhIFtjMJt
 vnBfH5tBGx1NI2uBeAXYPF4BvFFjP1LuuhfDDiAKG/rLbeeqsh9CkxoIfNQoCFRH/fZJ1Xk/j
 GswtCm02yyDTsSeAqvL5iQDoE7lQLyoYdDDIlutzd6bzFOEDVMVujEitzNc6JHD4Ubymczd4r
 UH5FOj9uaeZIaBkte1jnjiyRPvClDXepQlmTPwMmKP1EMDzLNhnO9Mak6veBhri303HiV8OVf
 zUBicoRk3TA63bUBhQ3NYkIr9ZKt5Ofj3t4jsgPaDqw1i2LODM2TJETwTHdgZyPMfarzjleFI
 UHDWcd7wowWTODicJZNgkPQtPVC2l8tFB0mc3e8R+NjaDkXszRm490/XyBDs9s/J4onpVYENj
 F2GlVkel0kXc49fFwYGCeflf4smb7C78c0/52Q/fEMBc/TZn+IguUXjUOYJSZjhH08w/5bBoB
 uOCseZaL4sBuAipe+ZKG2l7IAOYK4cXv3brcubcicD5P4LBsqr6vVZEirdGy9FeFmyAH5n3iI
 wHnxrMiskXBtcr+v5RKeGqfvrI1Y4RXXqKt7kxNP5YhZuH5VyOG1ee7r/F8RAMQaxc/fOUfqz
 C95CcABWiu99Gp+vvN8MWlGxbe3mY39zataWaakVoRfEcmxXVwFHcmNTZTmuVQYtE2HiPF21N
 C12KYEQleGePuMzB1Z89XBLaDagp7qkJ+XypH5luXZQ/99r4IjWh/hQHbFmYT+LY1efCDoVwJ
 kTiUMQyyhieIbfNq19HdcsxbYGwn8wyIQj9nuvFRP0bWeRW+/DF2MEAcrLslAcLdx/NjmZJXd
 GJNEBB40Sq+21gXNTzWYCYb4amvOnRxvJwpOFQeOqnbyOndDmKPUdAHUrrjxaHFSjJMt77Gw8
 36a8C4BQbH6eIQJdG56PN6Uce/r5YnEQiSYR4leUYF5v1aLh9HCoi5YzZpZGAGlS/BE4XK1pG
 eyBRzzGyzVNED5DDPyfeRhBfq/UdRVEW20ZkQKWukaFdB6vGZd2i+SZRr6MJrYw6pWBF/lJMv
 Be8uaGJ7iBWSKV5CWV0ueBPy8TtGSGCLaurz6EbRMFlzebKLUqXubHk/aRx1R9MKMjlJgWON5
 3csK+6FYbQhXcuX6IXNaq8p8CiEKVIaFjJ9XoUVkvgepCMeP27WDIrCAOU00sFIUTbyf497g0
 eTlWopsJLzel+gxKFRKZQjVndS2bPKl8Tpl+32A6grAUSg==
Subject: [Buildroot] [PATCH 1/1] package/eudev/S10udevd: always pass
 --daemon and --pidfile
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both options are required for the init script to work. If someone were
to override UDEVD_ARGS and omit them it would break, so move them out
of UDEVD_ARGS.

Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
---
 package/eudev/S10udevd | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
diff --git a/package/eudev/S10udevd b/package/eudev/S10udevd
index a392b4cc9c..673ce02300 100644
--- a/package/eudev/S10udevd
+++ b/package/eudev/S10udevd
@@ -20,7 +20,7 @@ DAEMON="udevd"
 PIDFILE="/var/run/$DAEMON.pid"
 
 SETTLE_TIMEOUT=30
-UDEVD_ARGS="--daemon --pidfile $PIDFILE"
+UDEVD_ARGS=""
 
 # shellcheck source=/dev/null
 [ -r "/etc/default/$DAEMON" ] && . "/etc/default/$DAEMON"
@@ -30,7 +30,7 @@ start() {
 	[ -e /proc/sys/kernel/hotplug ] && printf '\000\000\000\000' > /proc/sys/kernel/hotplug
 	# shellcheck disable=SC2086 # we need the word splitting
 	start-stop-daemon --start --pidfile "$PIDFILE" --exec "/sbin/$DAEMON" \
-		-- $UDEVD_ARGS
+		-- --daemon --pidfile "$PIDFILE" $UDEVD_ARGS
 	status=$?
 	if [ "$status" -eq 0 ]; then
 		echo "OK"
-- 
2.55.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
